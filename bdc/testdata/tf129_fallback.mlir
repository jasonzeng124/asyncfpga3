module {
  handshake.func @tf129(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "m", "p", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %3:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 7 : i32} : <>, <i32>
    %6 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 3 : i32} : <>, <i32>
    %8 = source {handshake.bb = 0 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 7 : i8} : <>, <i8>
    %10 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %11 = addi %1#3, %5 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %12 = xori %1#2, %2#3 {handshake.bb = 0 : ui32, handshake.name = "xori0"} : <i32>
    %13 = xori %1#1, %2#2 {handshake.bb = 0 : ui32, handshake.name = "xori1"} : <i32>
    %14 = trunci %2#1 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %15:2 = fork [2] %14 {handshake.bb = 0 : ui32, handshake.name = "fork4"} : <i8>
    %16 = addi %3#1, %7 {handshake.bb = 0 : ui32, handshake.name = "addi1"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 0 : ui32, handshake.name = "fork5"} : <i32>
    %18 = cmpi ugt, %15#1, %9 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %19 = cmpi sgt, %17#1, %10 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i32>
    %20 = andi %18, %19 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i1>
    %21:10 = fork [10] %20 {handshake.bb = 0 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult, %falseResult = cond_br %21#9, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %21#8, %15#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    %trueResult_2, %falseResult_3 = cond_br %21#7, %12 {handshake.bb = 0 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %21#6, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %22 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#0, %22 {handshake.bb = 0 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink0"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 0 : ui32, handshake.name = "extui21"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#5, %3#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#4, %2#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_11 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink3"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %17#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %21#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %24 = mux %34#0 [%trueResult, %trueResult_326] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %25 = mux %34#1 [%trueResult_0, %trueResult_328] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i8>, <i8>] to <i8>
    %26 = mux %34#2 [%trueResult_2, %trueResult_330] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = mux %34#3 [%trueResult_4, %trueResult_332] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %34#4 [%23, %trueResult_334] {handshake.bb = 1 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %34#5 [%trueResult_8, %trueResult_336] {handshake.bb = 1 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %31 = mux %34#6 [%trueResult_10, %trueResult_338] {handshake.bb = 1 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %34#7 [%trueResult_12, %trueResult_340] {handshake.bb = 1 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %34#8 [%trueResult_14, %trueResult_342] {handshake.bb = 1 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_16, %trueResult_344]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %34:9 = fork [9] %index {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %35:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = constant %35#2 {handshake.bb = 1 : ui32, handshake.name = "constant36", value = 0 : i32} : <>, <i32>
    %37 = cmpi sgt, %30#1, %36 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %38:11 = fork [11] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %38#10, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink5"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %38#9, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %39 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %trueResult_22, %falseResult_23 = cond_br %38#0, %39 {handshake.bb = 1 : ui32, handshake.name = "cond_br25"} : <i1>, <i1>
    sink %falseResult_23 {handshake.name = "sink6"} : <i1>
    %40 = extui %trueResult_22 {handshake.bb = 1 : ui32, handshake.name = "extui22"} : <i1> to <i32>
    %trueResult_24, %falseResult_25 = cond_br %38#8, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %38#7, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %38#6, %32 {handshake.bb = 1 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %38#5, %33 {handshake.bb = 1 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %38#4, %25 {handshake.bb = 1 : ui32, handshake.name = "cond_br30"} : <i1>, <i8>
    %41 = trunci %falseResult_33 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i8> to <i2>
    %trueResult_34, %falseResult_35 = cond_br %38#3, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %38#2, %35#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br32"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %38#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink7"} : <i32>
    %42 = mux %59#0 [%trueResult_18, %trueResult_190] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %59#1 [%trueResult_20, %trueResult_192] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %59#2 [%40, %trueResult_194] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %45:2 = fork [2] %44 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %46 = trunci %45#0 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i32> to <i8>
    %47 = mux %59#3 [%trueResult_24, %trueResult_196] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %59#4 [%trueResult_26, %trueResult_198] {handshake.bb = 2 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %49:3 = fork [3] %48 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i32> to <i8>
    %51 = constant %64 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i8} : <>, <i8>
    %52 = mux %59#5 [%trueResult_28, %trueResult_200] {handshake.bb = 2 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %54 = mux %59#6 [%trueResult_30, %trueResult_202] {handshake.bb = 2 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %59#7 [%trueResult_32, %trueResult_204] {handshake.bb = 2 : ui32, handshake.name = "mux16"} : <i1>, [<i8>, <i8>] to <i8>
    %56:4 = fork [4] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i8>
    %57 = mux %59#8 [%trueResult_34, %trueResult_206] {handshake.bb = 2 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %result_40, %index_41 = control_merge [%trueResult_36, %trueResult_208]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %59:9 = fork [9] %index_41 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %60:2 = fork [2] %result_40 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <>
    %64 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant41", value = 7 : i32} : <>, <i32>
    %cs1_1s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = 16 : i32} : <>, <i32>
    %70 = shli %53#1, %cs1_1c {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %cs1_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = 16 : i32} : <>, <i32>
    %71 = shrsi %70, %cs1_0c {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %72 = andi %50, %51 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i8>
    %73 = extui %72 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i8> to <i32>
    %74 = addi %73, %49#2 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %75 = addi %71, %74 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %76 = andi %46, %56#1 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i8>
    %77 = cmpi eq, %76, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i8>
    %cs0_1s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_1", value = 24 : i32} : <>, <i32>
    %78 = shli %58#1, %cs0_1c {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i32>
    %cs0_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs0_0", value = 24 : i32} : <>, <i32>
    %79 = shrsi %78, %cs0_0c {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %80 = extui %56#3 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i8> to <i32>
    %81 = select %77[%80, %79] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %82 = addi %75, %81 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i32>
    %83:2 = fork [2] %82 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i32>
    %84 = cmpi ugt, %83#1, %69 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %85:14 = fork [14] %84 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i1>
    %86 = constant %60#0 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %trueResult_42, %falseResult_43 = cond_br %85#0, %86 {handshake.bb = 2 : ui32, handshake.name = "cond_br34"} : <i1>, <i1>
    sink %falseResult_43 {handshake.name = "sink8"} : <i1>
    %87 = extui %trueResult_42 {handshake.bb = 3 : ui32, handshake.name = "extui24"} : <i1> to <i4>
    %trueResult_44, %falseResult_45 = cond_br %85#13, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %85#12, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %85#11, %49#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %85#10, %53#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %85#9, %54 {handshake.bb = 2 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %85#8, %56#2 {handshake.bb = 2 : ui32, handshake.name = "cond_br40"} : <i1>, <i8>
    %trueResult_56, %falseResult_57 = cond_br %85#7, %58#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %85#6, %45#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %85#5, %83#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    sink %falseResult_61 {handshake.name = "sink9"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %85#3, %85#4 {handshake.bb = 2 : ui32, handshake.name = "cond_br44"} : <i1>, <i1>
    sink %falseResult_63 {handshake.name = "sink10"} : <i1>
    %trueResult_64, %falseResult_65 = cond_br %85#2, %60#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %85#1, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    sink %trueResult_66 {handshake.name = "sink11"} : <i32>
    %88 = mux %102#0 [%87, %trueResult_162] {handshake.bb = 3 : ui32, handshake.name = "mux18"} : <i1>, [<i4>, <i4>] to <i4>
    %89 = mux %102#1 [%trueResult_44, %trueResult_164] {handshake.bb = 3 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %102#2 [%trueResult_46, %trueResult_166] {handshake.bb = 3 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %102#3 [%trueResult_48, %trueResult_168] {handshake.bb = 3 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %92 = mux %102#4 [%trueResult_50, %trueResult_170] {handshake.bb = 3 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %93 = mux %102#5 [%trueResult_52, %trueResult_172] {handshake.bb = 3 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %94 = mux %102#6 [%trueResult_54, %trueResult_174] {handshake.bb = 3 : ui32, handshake.name = "mux24"} : <i1>, [<i8>, <i8>] to <i8>
    %95 = mux %102#7 [%trueResult_56, %trueResult_176] {handshake.bb = 3 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %96:2 = fork [2] %95 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %97 = trunci %96#0 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i32> to <i1>
    %98 = constant %103 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = true} : <>, <i1>
    %99 = mux %102#8 [%trueResult_58, %trueResult_178] {handshake.bb = 3 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %100 = mux %102#9 [%trueResult_60, %trueResult_180] {handshake.bb = 3 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = mux %102#10 [%trueResult_62, %trueResult_182] {handshake.bb = 3 : ui32, handshake.name = "mux28"} : <i1>, [<i1>, <i1>] to <i1>
    %result_68, %index_69 = control_merge [%trueResult_64, %trueResult_184]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %102:11 = fork [11] %index_69 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i1>
    %103 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %104 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %105 = andi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i1>
    %106 = constant %104 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %107 = cmpi eq, %105, %106 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i1>
    %108:12 = fork [12] %107 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_70, %falseResult_71 = cond_br %108#1, %90 {handshake.bb = 3 : ui32, handshake.name = "cond_br47"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %108#2, %91 {handshake.bb = 3 : ui32, handshake.name = "cond_br48"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %108#3, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br49"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %108#4, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br50"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %108#5, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br51"} : <i1>, <i8>
    %trueResult_80, %falseResult_81 = cond_br %108#6, %96#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br52"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %108#7, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br53"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %108#8, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br54"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %108#9, %101 {handshake.bb = 3 : ui32, handshake.name = "cond_br55"} : <i1>, <i1>
    %trueResult_88, %falseResult_89 = cond_br %108#0, %88 {handshake.bb = 3 : ui32, handshake.name = "cond_br56"} : <i1>, <i4>
    %trueResult_90, %falseResult_91 = cond_br %108#10, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br57"} : <i1>, <i32>
    %trueResult_92, %falseResult_93 = cond_br %108#11, %result_68 {handshake.bb = 3 : ui32, handshake.name = "cond_br58"} : <i1>, <>
    %109 = merge %falseResult_71 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %110 = merge %falseResult_73 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %111 = merge %falseResult_75 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %112 = merge %falseResult_77 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %113 = merge %falseResult_79 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i8>
    %114 = merge %falseResult_81 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %116 = trunci %115#0 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i32> to <i8>
    %117 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i8} : <>, <i8>
    %118 = merge %falseResult_83 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %119 = merge %falseResult_85 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %120 = merge %falseResult_87 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i1>
    %121 = merge %falseResult_89 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i4>
    %122 = merge %falseResult_91 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %result_94, %index_95 = control_merge [%falseResult_93]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_95 {handshake.name = "sink12"} : <i1>
    %123 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %125 = shrui %116, %117 {handshake.bb = 4 : ui32, handshake.name = "shrui0"} : <i8>
    %126 = trunci %125 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i8> to <i7>
    %127 = constant %123 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = -1 : i7} : <>, <i7>
    %128 = andi %126, %127 {handshake.bb = 4 : ui32, handshake.name = "andi4"} : <i7>
    %129 = br %128 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i7>
    %130 = extui %129 {handshake.bb = 6 : ui32, handshake.name = "extui25"} : <i7> to <i33>
    %131 = br %109 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %132 = br %110 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %133 = br %111 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %134 = br %112 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %135 = br %113 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i8>
    %136 = br %115#1 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %137 = br %118 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %138 = br %119 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %139 = br %120 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i1>
    %140 = br %121 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i4>
    %141 = br %122 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %142 = br %result_94 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <>
    %143 = merge %trueResult_70 {handshake.bb = 5 : ui32, handshake.name = "merge11"} : <i32>
    %144 = merge %trueResult_72 {handshake.bb = 5 : ui32, handshake.name = "merge12"} : <i32>
    %145 = merge %trueResult_74 {handshake.bb = 5 : ui32, handshake.name = "merge13"} : <i32>
    %146:2 = fork [2] %145 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i32>
    %147 = extsi %146#0 {handshake.bb = 5 : ui32, handshake.name = "extsi2"} : <i32> to <i33>
    %148 = constant %157 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i33} : <>, <i33>
    %149 = merge %trueResult_76 {handshake.bb = 5 : ui32, handshake.name = "merge14"} : <i32>
    %150 = merge %trueResult_78 {handshake.bb = 5 : ui32, handshake.name = "merge15"} : <i8>
    %151 = merge %trueResult_80 {handshake.bb = 5 : ui32, handshake.name = "merge16"} : <i32>
    %152 = merge %trueResult_82 {handshake.bb = 5 : ui32, handshake.name = "merge17"} : <i32>
    %153 = merge %trueResult_84 {handshake.bb = 5 : ui32, handshake.name = "merge18"} : <i32>
    %154 = merge %trueResult_86 {handshake.bb = 5 : ui32, handshake.name = "merge19"} : <i1>
    %155 = merge %trueResult_88 {handshake.bb = 5 : ui32, handshake.name = "merge20"} : <i4>
    %156 = merge %trueResult_90 {handshake.bb = 5 : ui32, handshake.name = "merge21"} : <i32>
    %result_96, %index_97 = control_merge [%trueResult_92]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_97 {handshake.name = "sink13"} : <i1>
    %157 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %158 = addi %147, %148 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i33>
    %159 = br %158 {handshake.bb = 5 : ui32, handshake.name = "br19"} : <i33>
    %160 = br %143 {handshake.bb = 5 : ui32, handshake.name = "br20"} : <i32>
    %161 = br %144 {handshake.bb = 5 : ui32, handshake.name = "br21"} : <i32>
    %162 = br %146#1 {handshake.bb = 5 : ui32, handshake.name = "br22"} : <i32>
    %163 = br %149 {handshake.bb = 5 : ui32, handshake.name = "br23"} : <i32>
    %164 = br %150 {handshake.bb = 5 : ui32, handshake.name = "br24"} : <i8>
    %165 = br %151 {handshake.bb = 5 : ui32, handshake.name = "br25"} : <i32>
    %166 = br %152 {handshake.bb = 5 : ui32, handshake.name = "br26"} : <i32>
    %167 = br %153 {handshake.bb = 5 : ui32, handshake.name = "br27"} : <i32>
    %168 = br %154 {handshake.bb = 5 : ui32, handshake.name = "br28"} : <i1>
    %169 = br %155 {handshake.bb = 5 : ui32, handshake.name = "br29"} : <i4>
    %170 = br %156 {handshake.bb = 5 : ui32, handshake.name = "br30"} : <i32>
    %171 = br %result_96 {handshake.bb = 5 : ui32, handshake.name = "br31"} : <>
    %172 = mux %198#1 [%130, %159] {handshake.bb = 6 : ui32, handshake.name = "mux29"} : <i1>, [<i33>, <i33>] to <i33>
    %173 = mux %198#2 [%131, %160] {handshake.bb = 6 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %174 = mux %198#3 [%132, %161] {handshake.bb = 6 : ui32, handshake.name = "mux31"} : <i1>, [<i32>, <i32>] to <i32>
    %175:2 = fork [2] %174 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i32>
    %176 = mux %198#4 [%133, %162] {handshake.bb = 6 : ui32, handshake.name = "mux32"} : <i1>, [<i32>, <i32>] to <i32>
    %177 = mux %198#5 [%134, %163] {handshake.bb = 6 : ui32, handshake.name = "mux33"} : <i1>, [<i32>, <i32>] to <i32>
    %178 = mux %198#6 [%135, %164] {handshake.bb = 6 : ui32, handshake.name = "mux34"} : <i1>, [<i8>, <i8>] to <i8>
    %179:2 = fork [2] %178 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i8>
    %180 = extui %179#0 {handshake.bb = 6 : ui32, handshake.name = "extui26"} : <i8> to <i9>
    %182 = mux %198#7 [%136, %165] {handshake.bb = 6 : ui32, handshake.name = "mux35"} : <i1>, [<i32>, <i32>] to <i32>
    %183:2 = fork [2] %182 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %184 = trunci %183#0 {handshake.bb = 6 : ui32, handshake.name = "trunci14"} : <i32> to <i31>
    %185 = constant %203 {handshake.bb = 6 : ui32, handshake.name = "constant14", value = -65536 : i31} : <>, <i31>
    %186 = mux %198#8 [%137, %166] {handshake.bb = 6 : ui32, handshake.name = "mux36"} : <i1>, [<i32>, <i32>] to <i32>
    %187:3 = fork [3] %186 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %188 = trunci %187#0 {handshake.bb = 6 : ui32, handshake.name = "trunci15"} : <i32> to <i16>
    %189 = constant %202 {handshake.bb = 6 : ui32, handshake.name = "constant15", value = -1 : i16} : <>, <i16>
    %190 = mux %198#9 [%138, %167] {handshake.bb = 6 : ui32, handshake.name = "mux37"} : <i1>, [<i32>, <i32>] to <i32>
    %191 = mux %198#10 [%139, %168] {handshake.bb = 6 : ui32, handshake.name = "mux38"} : <i1>, [<i1>, <i1>] to <i1>
    %192 = mux %198#0 [%140, %169] {handshake.bb = 6 : ui32, handshake.name = "mux39"} : <i1>, [<i4>, <i4>] to <i4>
    %193:3 = fork [3] %192 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i4>
    %194 = extui %193#1 {handshake.bb = 6 : ui32, handshake.name = "extui27"} : <i4> to <i5>
    %196 = extui %193#2 {handshake.bb = 6 : ui32, handshake.name = "extui28"} : <i4> to <i32>
    %197 = mux %198#11 [%141, %170] {handshake.bb = 6 : ui32, handshake.name = "mux40"} : <i1>, [<i32>, <i32>] to <i32>
    %result_98, %index_99 = control_merge [%142, %171]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %198:12 = fork [12] %index_99 {handshake.bb = 6 : ui32, handshake.name = "fork32"} : <i1>
    %202 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %203 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %204 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %205 = constant %204 {handshake.bb = 6 : ui32, handshake.name = "constant50", value = 9 : i32} : <>, <i32>
    %206 = source {handshake.bb = 6 : ui32, handshake.name = "source16"} : <>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source17"} : <>
    %215 = source {handshake.bb = 6 : ui32, handshake.name = "source20"} : <>
    %cs2_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs2_0", value = 1 : i9} : <>, <i9>
    %216 = addi %180, %cs2_0c {handshake.bb = 6 : ui32, handshake.name = "addi6"} : <i9>
    %217 = extui %216 {handshake.bb = 6 : ui32, handshake.name = "extui29"} : <i9> to <i32>
    %cs6_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs6_1"} : <>
    %cs6_1c = constant %cs6_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs6_1", value = 16 : i32} : <>, <i32>
    %218 = shli %187#2, %cs6_1c {handshake.bb = 6 : ui32, handshake.name = "shli2"} : <i32>
    %cs6_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs6_0"} : <>
    %cs6_0c = constant %cs6_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs6_0", value = 16 : i32} : <>, <i32>
    %219 = shrsi %218, %cs6_0c {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %220 = addi %219, %205 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %221 = ori %217, %220 {handshake.bb = 6 : ui32, handshake.name = "ori0"} : <i32>
    %222 = andi %184, %185 {handshake.bb = 6 : ui32, handshake.name = "andi5"} : <i31>
    %223 = extui %222 {handshake.bb = 6 : ui32, handshake.name = "extui30"} : <i31> to <i33>
    %224 = cmpi sgt, %172, %223 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i33>
    %225 = andi %188, %189 {handshake.bb = 6 : ui32, handshake.name = "andi6"} : <i16>
    %226 = extui %225 {handshake.bb = 6 : ui32, handshake.name = "extui31"} : <i16> to <i32>
    %227 = select %224[%197, %226] {handshake.bb = 6 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %228 = andi %221, %227 {handshake.bb = 6 : ui32, handshake.name = "andi7"} : <i32>
    %229:3 = fork [3] %228 {handshake.bb = 6 : ui32, handshake.name = "fork37"} : <i32>
    %230 = trunci %229#0 {handshake.bb = 6 : ui32, handshake.name = "trunci16"} : <i32> to <i8>
    %232 = trunci %229#1 {handshake.bb = 6 : ui32, handshake.name = "trunci17"} : <i32> to <i1>
    %233 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant18", value = true} : <>, <i1>
    %234 = andi %232, %233 {handshake.bb = 6 : ui32, handshake.name = "andi8"} : <i1>
    %235 = constant %215 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = false} : <>, <i1>
    %236 = cmpi eq, %234, %235 {handshake.bb = 6 : ui32, handshake.name = "cmpi7"} : <i1>
    %cs7_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs7_0"} : <>
    %cs7_0c = constant %cs7_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs7_0", value = 1 : i8} : <>, <i8>
    %237 = shrui %230, %cs7_0c {handshake.bb = 6 : ui32, handshake.name = "shrui1"} : <i8>
    %238 = trunci %237 {handshake.bb = 6 : ui32, handshake.name = "trunci18"} : <i8> to <i7>
    %239 = constant %206 {handshake.bb = 6 : ui32, handshake.name = "constant20", value = -1 : i7} : <>, <i7>
    %240 = andi %238, %239 {handshake.bb = 6 : ui32, handshake.name = "andi9"} : <i7>
    %cs3_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs3_0", value = 1 : i5} : <>, <i5>
    %241 = addi %194, %cs3_0c {handshake.bb = 6 : ui32, handshake.name = "addi8"} : <i5>
    %242 = extui %241 {handshake.bb = 6 : ui32, handshake.name = "extui32"} : <i5> to <i7>
    %243 = select %236[%242, %240] {handshake.bb = 6 : ui32, handshake.name = "select2"} : <i1>, <i7>
    %244 = extui %243 {handshake.bb = 6 : ui32, handshake.name = "extui33"} : <i7> to <i32>
    %cs4_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs4_1"} : <>
    %cs4_1c = constant %cs4_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs4_1", value = 4 : i32} : <>, <i32>
    %245 = shli %175#1, %cs4_1c {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %246 = subi %244, %245 {handshake.bb = 6 : ui32, handshake.name = "subi0"} : <i32>
    %cs5_1s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs5_1"} : <>
    %cs5_1c = constant %cs5_1s {handshake.bb = 6 : ui32, handshake.name = "constant_cs5_1", value = 24 : i32} : <>, <i32>
    %247 = shli %196, %cs5_1c {handshake.bb = 6 : ui32, handshake.name = "shli4"} : <i32>
    %cs5_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs5_0"} : <>
    %cs5_0c = constant %cs5_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs5_0", value = 24 : i32} : <>, <i32>
    %248 = shrsi %247, %cs5_0c {handshake.bb = 6 : ui32, handshake.name = "shrsi3"} : <i32>
    %249 = andi %246, %248 {handshake.bb = 6 : ui32, handshake.name = "andi10"} : <i32>
    %cs4_0s = source {handshake.bb = 6 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 6 : ui32, handshake.name = "constant_cs4_0", value = 4 : i32} : <>, <i32>
    %250 = cmpi ugt, %249, %cs4_0c {handshake.bb = 6 : ui32, handshake.name = "cmpi8"} : <i32>
    %251:12 = fork [12] %250 {handshake.bb = 6 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_100, %falseResult_101 = cond_br %251#11, %173 {handshake.bb = 6 : ui32, handshake.name = "cond_br59"} : <i1>, <i32>
    %trueResult_102, %falseResult_103 = cond_br %251#10, %175#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br60"} : <i1>, <i32>
    %trueResult_104, %falseResult_105 = cond_br %251#9, %176 {handshake.bb = 6 : ui32, handshake.name = "cond_br61"} : <i1>, <i32>
    %trueResult_106, %falseResult_107 = cond_br %251#8, %177 {handshake.bb = 6 : ui32, handshake.name = "cond_br62"} : <i1>, <i32>
    %trueResult_108, %falseResult_109 = cond_br %251#7, %179#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br63"} : <i1>, <i8>
    %trueResult_110, %falseResult_111 = cond_br %251#6, %183#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br64"} : <i1>, <i32>
    %trueResult_112, %falseResult_113 = cond_br %251#5, %187#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br65"} : <i1>, <i32>
    %trueResult_114, %falseResult_115 = cond_br %251#4, %190 {handshake.bb = 6 : ui32, handshake.name = "cond_br66"} : <i1>, <i32>
    %trueResult_116, %falseResult_117 = cond_br %251#3, %191 {handshake.bb = 6 : ui32, handshake.name = "cond_br67"} : <i1>, <i1>
    %trueResult_118, %falseResult_119 = cond_br %251#0, %193#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br68"} : <i1>, <i4>
    %trueResult_120, %falseResult_121 = cond_br %251#2, %result_98 {handshake.bb = 6 : ui32, handshake.name = "cond_br69"} : <i1>, <>
    %trueResult_122, %falseResult_123 = cond_br %251#1, %229#2 {handshake.bb = 6 : ui32, handshake.name = "cond_br70"} : <i1>, <i32>
    sink %trueResult_122 {handshake.name = "sink14"} : <i32>
    %252 = merge %trueResult_100 {handshake.bb = 7 : ui32, handshake.name = "merge22"} : <i32>
    %253 = merge %trueResult_102 {handshake.bb = 7 : ui32, handshake.name = "merge23"} : <i32>
    %254 = merge %trueResult_104 {handshake.bb = 7 : ui32, handshake.name = "merge24"} : <i32>
    %255 = merge %trueResult_106 {handshake.bb = 7 : ui32, handshake.name = "merge25"} : <i32>
    %256 = merge %trueResult_108 {handshake.bb = 7 : ui32, handshake.name = "merge26"} : <i8>
    %257 = merge %trueResult_110 {handshake.bb = 7 : ui32, handshake.name = "merge27"} : <i32>
    %258:2 = fork [2] %257 {handshake.bb = 7 : ui32, handshake.name = "fork39"} : <i32>
    %259 = merge %trueResult_112 {handshake.bb = 7 : ui32, handshake.name = "merge28"} : <i32>
    %260 = merge %trueResult_114 {handshake.bb = 7 : ui32, handshake.name = "merge29"} : <i32>
    %261 = merge %trueResult_116 {handshake.bb = 7 : ui32, handshake.name = "merge30"} : <i1>
    %262 = merge %trueResult_118 {handshake.bb = 7 : ui32, handshake.name = "merge31"} : <i4>
    %result_124, %index_125 = control_merge [%trueResult_120]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_125 {handshake.name = "sink15"} : <i1>
    %cs8_1s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs8_1"} : <>
    %cs8_1c = constant %cs8_1s {handshake.bb = 7 : ui32, handshake.name = "constant_cs8_1", value = 16 : i32} : <>, <i32>
    %266 = shli %258#1, %cs8_1c {handshake.bb = 7 : ui32, handshake.name = "shli5"} : <i32>
    %cs8_0s = source {handshake.bb = 7 : ui32, handshake.name = "source_cs8_0"} : <>
    %cs8_0c = constant %cs8_0s {handshake.bb = 7 : ui32, handshake.name = "constant_cs8_0", value = 16 : i32} : <>, <i32>
    %267 = shrsi %266, %cs8_0c {handshake.bb = 7 : ui32, handshake.name = "shrsi4"} : <i32>
    %268 = br %267 {handshake.bb = 7 : ui32, handshake.name = "br32"} : <i32>
    %269 = br %252 {handshake.bb = 7 : ui32, handshake.name = "br33"} : <i32>
    %270 = br %253 {handshake.bb = 7 : ui32, handshake.name = "br34"} : <i32>
    %271 = br %254 {handshake.bb = 7 : ui32, handshake.name = "br35"} : <i32>
    %272 = br %255 {handshake.bb = 7 : ui32, handshake.name = "br36"} : <i32>
    %273 = br %256 {handshake.bb = 7 : ui32, handshake.name = "br37"} : <i8>
    %274 = br %258#0 {handshake.bb = 7 : ui32, handshake.name = "br38"} : <i32>
    %275 = br %259 {handshake.bb = 7 : ui32, handshake.name = "br39"} : <i32>
    %276 = br %260 {handshake.bb = 7 : ui32, handshake.name = "br40"} : <i32>
    %277 = br %261 {handshake.bb = 7 : ui32, handshake.name = "br41"} : <i1>
    %278 = br %262 {handshake.bb = 7 : ui32, handshake.name = "br42"} : <i4>
    %279 = br %result_124 {handshake.bb = 7 : ui32, handshake.name = "br43"} : <>
    %280 = merge %falseResult_101 {handshake.bb = 8 : ui32, handshake.name = "merge32"} : <i32>
    %281 = merge %falseResult_103 {handshake.bb = 8 : ui32, handshake.name = "merge33"} : <i32>
    %282:2 = fork [2] %281 {handshake.bb = 8 : ui32, handshake.name = "fork41"} : <i32>
    %283 = merge %falseResult_105 {handshake.bb = 8 : ui32, handshake.name = "merge34"} : <i32>
    %284:3 = fork [3] %283 {handshake.bb = 8 : ui32, handshake.name = "fork42"} : <i32>
    %285 = merge %falseResult_107 {handshake.bb = 8 : ui32, handshake.name = "merge35"} : <i32>
    %286 = merge %falseResult_109 {handshake.bb = 8 : ui32, handshake.name = "merge36"} : <i8>
    %287:2 = fork [2] %286 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i8>
    %288 = extui %287#0 {handshake.bb = 8 : ui32, handshake.name = "extui34"} : <i8> to <i10>
    %289 = constant %301 {handshake.bb = 8 : ui32, handshake.name = "constant21", value = -6 : i10} : <>, <i10>
    %290 = merge %falseResult_111 {handshake.bb = 8 : ui32, handshake.name = "merge37"} : <i32>
    %291 = merge %falseResult_113 {handshake.bb = 8 : ui32, handshake.name = "merge38"} : <i32>
    %292 = merge %falseResult_115 {handshake.bb = 8 : ui32, handshake.name = "merge39"} : <i32>
    %293:2 = fork [2] %292 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i32>
    %294 = trunci %293#0 {handshake.bb = 8 : ui32, handshake.name = "trunci19"} : <i32> to <i16>
    %295 = constant %304 {handshake.bb = 8 : ui32, handshake.name = "constant22", value = -1 : i16} : <>, <i16>
    %296 = merge %falseResult_117 {handshake.bb = 8 : ui32, handshake.name = "merge40"} : <i1>
    %297 = merge %falseResult_119 {handshake.bb = 8 : ui32, handshake.name = "merge41"} : <i4>
    %298:2 = fork [2] %297 {handshake.bb = 8 : ui32, handshake.name = "fork45"} : <i4>
    %299 = extui %298#1 {handshake.bb = 8 : ui32, handshake.name = "extui35"} : <i4> to <i32>
    %300 = merge %falseResult_123 {handshake.bb = 8 : ui32, handshake.name = "merge42"} : <i32>
    %result_126, %index_127 = control_merge [%falseResult_121]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_127 {handshake.name = "sink16"} : <i1>
    %301 = source {handshake.bb = 8 : ui32, handshake.name = "source22"} : <>
    %302 = source {handshake.bb = 8 : ui32, handshake.name = "source23"} : <>
    %303 = constant %302 {handshake.bb = 8 : ui32, handshake.name = "constant58", value = -35 : i32} : <>, <i32>
    %304 = source {handshake.bb = 8 : ui32, handshake.name = "source24"} : <>
    %308 = andi %294, %295 {handshake.bb = 8 : ui32, handshake.name = "andi11"} : <i16>
    %309 = extui %308 {handshake.bb = 8 : ui32, handshake.name = "extui36"} : <i16> to <i32>
    %cs9_1s = source {handshake.bb = 8 : ui32, handshake.name = "source_cs9_1"} : <>
    %cs9_1c = constant %cs9_1s {handshake.bb = 8 : ui32, handshake.name = "constant_cs9_1", value = 16 : i32} : <>, <i32>
    %310 = shli %282#1, %cs9_1c {handshake.bb = 8 : ui32, handshake.name = "shli6"} : <i32>
    %cs9_0s = source {handshake.bb = 8 : ui32, handshake.name = "source_cs9_0"} : <>
    %cs9_0c = constant %cs9_0s {handshake.bb = 8 : ui32, handshake.name = "constant_cs9_0", value = 16 : i32} : <>, <i32>
    %311 = shrsi %310, %cs9_0c {handshake.bb = 8 : ui32, handshake.name = "shrsi5"} : <i32>
    %312 = addi %309, %311 {handshake.bb = 8 : ui32, handshake.name = "addi9"} : <i32>
    %313 = cmpi slt, %284#2, %303 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %314 = select %313[%284#1, %299] {handshake.bb = 8 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %315 = addi %288, %289 {handshake.bb = 8 : ui32, handshake.name = "addi10"} : <i10>
    %316 = extsi %315 {handshake.bb = 8 : ui32, handshake.name = "extsi3"} : <i10> to <i32>
    %317 = subi %314, %316 {handshake.bb = 8 : ui32, handshake.name = "subi1"} : <i32>
    %318 = andi %312, %317 {handshake.bb = 8 : ui32, handshake.name = "andi12"} : <i32>
    %319 = xori %300, %318 {handshake.bb = 8 : ui32, handshake.name = "xori2"} : <i32>
    %320 = br %319 {handshake.bb = 8 : ui32, handshake.name = "br44"} : <i32>
    %321 = br %280 {handshake.bb = 8 : ui32, handshake.name = "br45"} : <i32>
    %322 = br %282#0 {handshake.bb = 8 : ui32, handshake.name = "br46"} : <i32>
    %323 = br %284#0 {handshake.bb = 8 : ui32, handshake.name = "br47"} : <i32>
    %324 = br %285 {handshake.bb = 8 : ui32, handshake.name = "br48"} : <i32>
    %325 = br %287#1 {handshake.bb = 8 : ui32, handshake.name = "br49"} : <i8>
    %326 = br %290 {handshake.bb = 8 : ui32, handshake.name = "br50"} : <i32>
    %327 = br %291 {handshake.bb = 8 : ui32, handshake.name = "br51"} : <i32>
    %328 = br %293#1 {handshake.bb = 8 : ui32, handshake.name = "br52"} : <i32>
    %329 = br %296 {handshake.bb = 8 : ui32, handshake.name = "br53"} : <i1>
    %330 = br %298#0 {handshake.bb = 8 : ui32, handshake.name = "br54"} : <i4>
    %331 = br %result_126 {handshake.bb = 8 : ui32, handshake.name = "br55"} : <>
    %332 = mux %359#1 [%268, %320] {handshake.bb = 9 : ui32, handshake.name = "mux41"} : <i1>, [<i32>, <i32>] to <i32>
    %333:3 = fork [3] %332 {handshake.bb = 9 : ui32, handshake.name = "fork47"} : <i32>
    %334 = mux %359#2 [%269, %321] {handshake.bb = 9 : ui32, handshake.name = "mux42"} : <i1>, [<i32>, <i32>] to <i32>
    %335 = mux %359#3 [%270, %322] {handshake.bb = 9 : ui32, handshake.name = "mux43"} : <i1>, [<i32>, <i32>] to <i32>
    %336:4 = fork [4] %335 {handshake.bb = 9 : ui32, handshake.name = "fork48"} : <i32>
    %337 = trunci %336#0 {handshake.bb = 9 : ui32, handshake.name = "trunci20"} : <i32> to <i8>
    %338 = constant %384 {handshake.bb = 9 : ui32, handshake.name = "constant23", value = -1 : i8} : <>, <i8>
    %339 = mux %359#4 [%271, %323] {handshake.bb = 9 : ui32, handshake.name = "mux44"} : <i1>, [<i32>, <i32>] to <i32>
    %340:6 = fork [6] %339 {handshake.bb = 9 : ui32, handshake.name = "fork49"} : <i32>
    %341 = trunci %340#0 {handshake.bb = 9 : ui32, handshake.name = "trunci21"} : <i32> to <i16>
    %343 = mux %359#5 [%272, %324] {handshake.bb = 9 : ui32, handshake.name = "mux45"} : <i1>, [<i32>, <i32>] to <i32>
    %344 = mux %359#6 [%273, %325] {handshake.bb = 9 : ui32, handshake.name = "mux46"} : <i1>, [<i8>, <i8>] to <i8>
    %345:2 = fork [2] %344 {handshake.bb = 9 : ui32, handshake.name = "fork50"} : <i8>
    %346 = extui %345#0 {handshake.bb = 9 : ui32, handshake.name = "extui37"} : <i8> to <i9>
    %347 = mux %359#7 [%274, %326] {handshake.bb = 9 : ui32, handshake.name = "mux47"} : <i1>, [<i32>, <i32>] to <i32>
    %348:3 = fork [3] %347 {handshake.bb = 9 : ui32, handshake.name = "fork51"} : <i32>
    %349 = mux %359#8 [%275, %327] {handshake.bb = 9 : ui32, handshake.name = "mux48"} : <i1>, [<i32>, <i32>] to <i32>
    %350:2 = fork [2] %349 {handshake.bb = 9 : ui32, handshake.name = "fork52"} : <i32>
    %351 = mux %359#9 [%276, %328] {handshake.bb = 9 : ui32, handshake.name = "mux49"} : <i1>, [<i32>, <i32>] to <i32>
    %352:4 = fork [4] %351 {handshake.bb = 9 : ui32, handshake.name = "fork53"} : <i32>
    %353 = trunci %352#0 {handshake.bb = 9 : ui32, handshake.name = "trunci22"} : <i32> to <i16>
    %354 = constant %377 {handshake.bb = 9 : ui32, handshake.name = "constant25", value = -1 : i16} : <>, <i16>
    %355 = mux %359#10 [%277, %329] {handshake.bb = 9 : ui32, handshake.name = "mux50"} : <i1>, [<i1>, <i1>] to <i1>
    %356 = mux %359#0 [%278, %330] {handshake.bb = 9 : ui32, handshake.name = "mux51"} : <i1>, [<i4>, <i4>] to <i4>
    %357:2 = fork [2] %356 {handshake.bb = 9 : ui32, handshake.name = "fork54"} : <i4>
    %358 = extui %357#1 {handshake.bb = 9 : ui32, handshake.name = "extui38"} : <i4> to <i9>
    %result_128, %index_129 = control_merge [%279, %331]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>] to <>, <i1>
    %359:11 = fork [11] %index_129 {handshake.bb = 9 : ui32, handshake.name = "fork55"} : <i1>
    %360 = source {handshake.bb = 9 : ui32, handshake.name = "source26"} : <>
    %361 = constant %360 {handshake.bb = 9 : ui32, handshake.name = "constant61", value = -8 : i32} : <>, <i32>
    %362 = source {handshake.bb = 9 : ui32, handshake.name = "source27"} : <>
    %363 = constant %362 {handshake.bb = 9 : ui32, handshake.name = "constant62", value = -12 : i32} : <>, <i32>
    %364 = source {handshake.bb = 9 : ui32, handshake.name = "source28"} : <>
    %365 = constant %364 {handshake.bb = 9 : ui32, handshake.name = "constant63", value = 15 : i32} : <>, <i32>
    %366 = source {handshake.bb = 9 : ui32, handshake.name = "source29"} : <>
    %367 = constant %366 {handshake.bb = 9 : ui32, handshake.name = "constant64", value = 14 : i32} : <>, <i32>
    %368 = source {handshake.bb = 9 : ui32, handshake.name = "source30"} : <>
    %369 = constant %368 {handshake.bb = 9 : ui32, handshake.name = "constant65", value = 6 : i32} : <>, <i32>
    %370 = source {handshake.bb = 9 : ui32, handshake.name = "source31"} : <>
    %371 = constant %370 {handshake.bb = 9 : ui32, handshake.name = "constant66", value = 25 : i32} : <>, <i32>
    %372 = source {handshake.bb = 9 : ui32, handshake.name = "source32"} : <>
    %373 = source {handshake.bb = 9 : ui32, handshake.name = "source33"} : <>
    %374 = constant %373 {handshake.bb = 9 : ui32, handshake.name = "constant68", value = 13 : i32} : <>, <i32>
    %375 = source {handshake.bb = 9 : ui32, handshake.name = "source34"} : <>
    %376 = constant %375 {handshake.bb = 9 : ui32, handshake.name = "constant69", value = 4 : i32} : <>, <i32>
    %377 = source {handshake.bb = 9 : ui32, handshake.name = "source35"} : <>
    %379 = source {handshake.bb = 9 : ui32, handshake.name = "source36"} : <>
    %380 = constant %379 {handshake.bb = 9 : ui32, handshake.name = "constant71", value = 9 : i32} : <>, <i32>
    %384 = source {handshake.bb = 9 : ui32, handshake.name = "source38"} : <>
    %388 = source {handshake.bb = 9 : ui32, handshake.name = "source40"} : <>
    %389 = constant %388 {handshake.bb = 9 : ui32, handshake.name = "constant75", value = 7 : i32} : <>, <i32>
    %390 = shrui %333#2, %374 {handshake.bb = 9 : ui32, handshake.name = "shrui2"} : <i32>
    %391 = xori %390, %348#2 {handshake.bb = 9 : ui32, handshake.name = "xori3"} : <i32>
    %392:4 = fork [4] %391 {handshake.bb = 9 : ui32, handshake.name = "fork59"} : <i32>
    %393 = shli %340#5, %376 {handshake.bb = 9 : ui32, handshake.name = "shli7"} : <i32>
    %394 = trunci %393 {handshake.bb = 9 : ui32, handshake.name = "trunci23"} : <i32> to <i20>
    %395 = constant %372 {handshake.bb = 9 : ui32, handshake.name = "constant26", value = -16 : i20} : <>, <i20>
    %396 = andi %394, %395 {handshake.bb = 9 : ui32, handshake.name = "andi13"} : <i20>
    %397 = extui %396 {handshake.bb = 9 : ui32, handshake.name = "extui39"} : <i20> to <i32>
    %398 = shli %340#4, %389 {handshake.bb = 9 : ui32, handshake.name = "shli8"} : <i32>
    %399 = cmpi eq, %397, %398 {handshake.bb = 9 : ui32, handshake.name = "cmpi10"} : <i32>
    %400 = select %399[%333#1, %392#3] {handshake.bb = 9 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs12_1s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs12_1"} : <>
    %cs12_1c = constant %cs12_1s {handshake.bb = 9 : ui32, handshake.name = "constant_cs12_1", value = 16 : i32} : <>, <i32>
    %401 = shli %392#2, %cs12_1c {handshake.bb = 9 : ui32, handshake.name = "shli9"} : <i32>
    %cs12_0s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs12_0"} : <>
    %cs12_0c = constant %cs12_0s {handshake.bb = 9 : ui32, handshake.name = "constant_cs12_0", value = 16 : i32} : <>, <i32>
    %402 = shrsi %401, %cs12_0c {handshake.bb = 9 : ui32, handshake.name = "shrsi6"} : <i32>
    %403 = cmpi ugt, %402, %392#1 {handshake.bb = 9 : ui32, handshake.name = "cmpi11"} : <i32>
    %cs11_2s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs11_2"} : <>
    %cs11_2c = constant %cs11_2s {handshake.bb = 9 : ui32, handshake.name = "constant_cs11_2", value = 24 : i32} : <>, <i32>
    %404 = shli %336#3, %cs11_2c {handshake.bb = 9 : ui32, handshake.name = "shli10"} : <i32>
    %cs11_1s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs11_1"} : <>
    %cs11_1c = constant %cs11_1s {handshake.bb = 9 : ui32, handshake.name = "constant_cs11_1", value = 24 : i32} : <>, <i32>
    %405 = shrsi %404, %cs11_1c {handshake.bb = 9 : ui32, handshake.name = "shrsi7"} : <i32>
    %406 = select %403[%352#3, %405] {handshake.bb = 9 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %cs11_0s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs11_0"} : <>
    %cs11_0c = constant %cs11_0s {handshake.bb = 9 : ui32, handshake.name = "constant_cs11_0", value = 24 : i32} : <>, <i32>
    %407 = shli %340#3, %cs11_0c {handshake.bb = 9 : ui32, handshake.name = "shli11"} : <i32>
    %408 = shrsi %407, %371 {handshake.bb = 9 : ui32, handshake.name = "shrsi8"} : <i32>
    %409 = subi %406, %408 {handshake.bb = 9 : ui32, handshake.name = "subi2"} : <i32>
    %410 = xori %400, %409 {handshake.bb = 9 : ui32, handshake.name = "xori4"} : <i32>
    %411 = cmpi ugt, %410, %380 {handshake.bb = 9 : ui32, handshake.name = "cmpi12"} : <i32>
    %412 = shrui %336#2, %369 {handshake.bb = 9 : ui32, handshake.name = "shrui3"} : <i32>
    %413 = xori %392#0, %367 {handshake.bb = 9 : ui32, handshake.name = "xori5"} : <i32>
    %414 = select %411[%412, %413] {handshake.bb = 9 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %415:3 = fork [3] %414 {handshake.bb = 9 : ui32, handshake.name = "fork60"} : <i32>
    %416 = andi %337, %338 {handshake.bb = 9 : ui32, handshake.name = "andi14"} : <i8>
    %417 = extui %416 {handshake.bb = 9 : ui32, handshake.name = "extui40"} : <i8> to <i32>
    %418 = addi %417, %415#2 {handshake.bb = 9 : ui32, handshake.name = "addi11"} : <i32>
    %419 = cmpi eq, %418, %365 {handshake.bb = 9 : ui32, handshake.name = "cmpi13"} : <i32>
    %420 = andi %353, %354 {handshake.bb = 9 : ui32, handshake.name = "andi15"} : <i16>
    %421 = extui %420 {handshake.bb = 9 : ui32, handshake.name = "extui41"} : <i16> to <i32>
    %422 = select %419[%340#2, %421] {handshake.bb = 9 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %423 = cmpi sgt, %358, %346 {handshake.bb = 9 : ui32, handshake.name = "cmpi14"} : <i9>
    %424 = select %423[%348#1, %363] {handshake.bb = 9 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %cs10_0s = source {handshake.bb = 9 : ui32, handshake.name = "source_cs10_0"} : <>
    %cs10_0c = constant %cs10_0s {handshake.bb = 9 : ui32, handshake.name = "constant_cs10_0", value = -1 : i16} : <>, <i16>
    %425 = andi %341, %cs10_0c {handshake.bb = 9 : ui32, handshake.name = "andi16"} : <i16>
    %426 = extui %425 {handshake.bb = 9 : ui32, handshake.name = "extui42"} : <i16> to <i32>
    %427 = xori %426, %350#1 {handshake.bb = 9 : ui32, handshake.name = "xori6"} : <i32>
    %428 = cmpi ult, %424, %427 {handshake.bb = 9 : ui32, handshake.name = "cmpi15"} : <i32>
    %429 = select %428[%415#1, %352#2] {handshake.bb = 9 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %430 = addi %422, %429 {handshake.bb = 9 : ui32, handshake.name = "addi12"} : <i32>
    %431 = cmpi ugt, %430, %361 {handshake.bb = 9 : ui32, handshake.name = "cmpi16"} : <i32>
    %432:13 = fork [13] %431 {handshake.bb = 9 : ui32, handshake.name = "fork61"} : <i1>
    %trueResult_130, %falseResult_131 = cond_br %432#12, %334 {handshake.bb = 9 : ui32, handshake.name = "cond_br71"} : <i1>, <i32>
    %trueResult_132, %falseResult_133 = cond_br %432#11, %336#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br72"} : <i1>, <i32>
    %trueResult_134, %falseResult_135 = cond_br %432#10, %340#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br73"} : <i1>, <i32>
    %trueResult_136, %falseResult_137 = cond_br %432#9, %343 {handshake.bb = 9 : ui32, handshake.name = "cond_br74"} : <i1>, <i32>
    %trueResult_138, %falseResult_139 = cond_br %432#8, %345#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br75"} : <i1>, <i8>
    %trueResult_140, %falseResult_141 = cond_br %432#7, %348#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br76"} : <i1>, <i32>
    %trueResult_142, %falseResult_143 = cond_br %432#6, %350#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br77"} : <i1>, <i32>
    %trueResult_144, %falseResult_145 = cond_br %432#5, %352#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br78"} : <i1>, <i32>
    %trueResult_146, %falseResult_147 = cond_br %432#4, %355 {handshake.bb = 9 : ui32, handshake.name = "cond_br79"} : <i1>, <i1>
    %trueResult_148, %falseResult_149 = cond_br %432#0, %357#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br80"} : <i1>, <i4>
    %trueResult_150, %falseResult_151 = cond_br %432#3, %333#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br81"} : <i1>, <i32>
    %433 = trunci %trueResult_150 {handshake.bb = 9 : ui32, handshake.name = "trunci24"} : <i32> to <i8>
    %trueResult_152, %falseResult_153 = cond_br %432#2, %415#0 {handshake.bb = 9 : ui32, handshake.name = "cond_br82"} : <i1>, <i32>
    %trueResult_154, %falseResult_155 = cond_br %432#1, %result_128 {handshake.bb = 9 : ui32, handshake.name = "cond_br83"} : <i1>, <>
    %434 = merge %trueResult_130 {handshake.bb = 10 : ui32, handshake.name = "merge43"} : <i32>
    %435 = merge %trueResult_132 {handshake.bb = 10 : ui32, handshake.name = "merge44"} : <i32>
    %436 = merge %trueResult_134 {handshake.bb = 10 : ui32, handshake.name = "merge45"} : <i32>
    %437 = merge %trueResult_136 {handshake.bb = 10 : ui32, handshake.name = "merge46"} : <i32>
    %438 = merge %trueResult_138 {handshake.bb = 10 : ui32, handshake.name = "merge47"} : <i8>
    %439 = merge %trueResult_140 {handshake.bb = 10 : ui32, handshake.name = "merge48"} : <i32>
    %440 = merge %trueResult_142 {handshake.bb = 10 : ui32, handshake.name = "merge49"} : <i32>
    %441:2 = fork [2] %440 {handshake.bb = 10 : ui32, handshake.name = "fork62"} : <i32>
    %442 = merge %trueResult_144 {handshake.bb = 10 : ui32, handshake.name = "merge50"} : <i32>
    %443 = merge %trueResult_146 {handshake.bb = 10 : ui32, handshake.name = "merge51"} : <i1>
    %444 = merge %trueResult_148 {handshake.bb = 10 : ui32, handshake.name = "merge52"} : <i4>
    %445 = merge %433 {handshake.bb = 10 : ui32, handshake.name = "merge53"} : <i8>
    %446 = constant %454 {handshake.bb = 10 : ui32, handshake.name = "constant27", value = -1 : i8} : <>, <i8>
    %447 = merge %trueResult_152 {handshake.bb = 10 : ui32, handshake.name = "merge54"} : <i32>
    %result_156, %index_157 = control_merge [%trueResult_154]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>] to <>, <i1>
    sink %index_157 {handshake.name = "sink17"} : <i1>
    %448 = source {handshake.bb = 10 : ui32, handshake.name = "source41"} : <>
    %449 = constant %448 {handshake.bb = 10 : ui32, handshake.name = "constant76", value = -18 : i32} : <>, <i32>
    %450 = source {handshake.bb = 10 : ui32, handshake.name = "source42"} : <>
    %454 = source {handshake.bb = 10 : ui32, handshake.name = "source44"} : <>
    %455 = source {handshake.bb = 10 : ui32, handshake.name = "source45"} : <>
    %456 = constant %455 {handshake.bb = 10 : ui32, handshake.name = "constant80", value = 3 : i32} : <>, <i32>
    %457 = andi %445, %446 {handshake.bb = 10 : ui32, handshake.name = "andi17"} : <i8>
    %458 = constant %450 {handshake.bb = 10 : ui32, handshake.name = "constant28", value = 32 : i8} : <>, <i8>
    %459 = cmpi eq, %457, %458 {handshake.bb = 10 : ui32, handshake.name = "cmpi17"} : <i8>
    %cs13_1s = source {handshake.bb = 10 : ui32, handshake.name = "source_cs13_1"} : <>
    %cs13_1c = constant %cs13_1s {handshake.bb = 10 : ui32, handshake.name = "constant_cs13_1", value = 24 : i32} : <>, <i32>
    %460 = shli %441#1, %cs13_1c {handshake.bb = 10 : ui32, handshake.name = "shli12"} : <i32>
    %cs13_0s = source {handshake.bb = 10 : ui32, handshake.name = "source_cs13_0"} : <>
    %cs13_0c = constant %cs13_0s {handshake.bb = 10 : ui32, handshake.name = "constant_cs13_0", value = 24 : i32} : <>, <i32>
    %461 = shrsi %460, %cs13_0c {handshake.bb = 10 : ui32, handshake.name = "shrsi9"} : <i32>
    %462 = select %459[%461, %449] {handshake.bb = 10 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %463 = xori %462, %456 {handshake.bb = 10 : ui32, handshake.name = "xori7"} : <i32>
    %464 = br %463 {handshake.bb = 10 : ui32, handshake.name = "br56"} : <i32>
    %465 = br %434 {handshake.bb = 10 : ui32, handshake.name = "br57"} : <i32>
    %466 = br %435 {handshake.bb = 10 : ui32, handshake.name = "br58"} : <i32>
    %467 = br %436 {handshake.bb = 10 : ui32, handshake.name = "br59"} : <i32>
    %468 = br %437 {handshake.bb = 10 : ui32, handshake.name = "br60"} : <i32>
    %469 = br %438 {handshake.bb = 10 : ui32, handshake.name = "br61"} : <i8>
    %470 = br %439 {handshake.bb = 10 : ui32, handshake.name = "br62"} : <i32>
    %471 = br %441#0 {handshake.bb = 10 : ui32, handshake.name = "br63"} : <i32>
    %472 = br %442 {handshake.bb = 10 : ui32, handshake.name = "br64"} : <i32>
    %473 = br %443 {handshake.bb = 10 : ui32, handshake.name = "br65"} : <i1>
    %474 = br %444 {handshake.bb = 10 : ui32, handshake.name = "br66"} : <i4>
    %475 = br %447 {handshake.bb = 10 : ui32, handshake.name = "br67"} : <i32>
    %476 = br %result_156 {handshake.bb = 10 : ui32, handshake.name = "br68"} : <>
    %477 = merge %falseResult_131 {handshake.bb = 11 : ui32, handshake.name = "merge55"} : <i32>
    %478 = merge %falseResult_133 {handshake.bb = 11 : ui32, handshake.name = "merge56"} : <i32>
    %479:4 = fork [4] %478 {handshake.bb = 11 : ui32, handshake.name = "fork64"} : <i32>
    %480 = trunci %479#0 {handshake.bb = 11 : ui32, handshake.name = "trunci25"} : <i32> to <i1>
    %482 = merge %falseResult_135 {handshake.bb = 11 : ui32, handshake.name = "merge57"} : <i32>
    %483:2 = fork [2] %482 {handshake.bb = 11 : ui32, handshake.name = "fork65"} : <i32>
    %484 = merge %falseResult_137 {handshake.bb = 11 : ui32, handshake.name = "merge58"} : <i32>
    %485 = merge %falseResult_139 {handshake.bb = 11 : ui32, handshake.name = "merge59"} : <i8>
    %486 = merge %falseResult_141 {handshake.bb = 11 : ui32, handshake.name = "merge60"} : <i32>
    %487:3 = fork [3] %486 {handshake.bb = 11 : ui32, handshake.name = "fork66"} : <i32>
    %488 = trunci %487#0 {handshake.bb = 11 : ui32, handshake.name = "trunci26"} : <i32> to <i16>
    %489 = constant %499 {handshake.bb = 11 : ui32, handshake.name = "constant30", value = 5 : i16} : <>, <i16>
    %490 = merge %falseResult_143 {handshake.bb = 11 : ui32, handshake.name = "merge61"} : <i32>
    %491 = merge %falseResult_145 {handshake.bb = 11 : ui32, handshake.name = "merge62"} : <i32>
    %492 = merge %falseResult_147 {handshake.bb = 11 : ui32, handshake.name = "merge63"} : <i1>
    %493 = merge %falseResult_149 {handshake.bb = 11 : ui32, handshake.name = "merge64"} : <i4>
    %494 = merge %falseResult_151 {handshake.bb = 11 : ui32, handshake.name = "merge65"} : <i32>
    %495 = merge %falseResult_153 {handshake.bb = 11 : ui32, handshake.name = "merge66"} : <i32>
    %result_158, %index_159 = control_merge [%falseResult_155]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>] to <>, <i1>
    sink %index_159 {handshake.name = "sink18"} : <i1>
    %496 = source {handshake.bb = 11 : ui32, handshake.name = "source46"} : <>
    %497 = constant %496 {handshake.bb = 11 : ui32, handshake.name = "constant81", value = -1 : i32} : <>, <i32>
    %498 = source {handshake.bb = 11 : ui32, handshake.name = "source47"} : <>
    %499 = source {handshake.bb = 11 : ui32, handshake.name = "source48"} : <>
    %507 = source {handshake.bb = 11 : ui32, handshake.name = "source51"} : <>
    %508 = shrui %488, %489 {handshake.bb = 11 : ui32, handshake.name = "shrui4"} : <i16>
    %509 = trunci %508 {handshake.bb = 11 : ui32, handshake.name = "trunci27"} : <i16> to <i11>
    %510 = constant %498 {handshake.bb = 11 : ui32, handshake.name = "constant31", value = -1 : i11} : <>, <i11>
    %511 = andi %509, %510 {handshake.bb = 11 : ui32, handshake.name = "andi18"} : <i11>
    %512 = extui %511 {handshake.bb = 11 : ui32, handshake.name = "extui43"} : <i11> to <i32>
    %cs14_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs14_0"} : <>
    %cs14_0c = constant %cs14_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %513 = andi %480, %cs14_0c {handshake.bb = 11 : ui32, handshake.name = "andi19"} : <i1>
    %514 = constant %507 {handshake.bb = 11 : ui32, handshake.name = "constant32", value = false} : <>, <i1>
    %515 = cmpi eq, %513, %514 {handshake.bb = 11 : ui32, handshake.name = "cmpi18"} : <i1>
    %cs15_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs15_1"} : <>
    %cs15_1c = constant %cs15_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs15_1", value = 1 : i32} : <>, <i32>
    %516 = shrui %479#3, %cs15_1c {handshake.bb = 11 : ui32, handshake.name = "shrui5"} : <i32>
    %cs16_1s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs16_1"} : <>
    %cs16_1c = constant %cs16_1s {handshake.bb = 11 : ui32, handshake.name = "constant_cs16_1", value = 24 : i32} : <>, <i32>
    %517 = shli %487#2, %cs16_1c {handshake.bb = 11 : ui32, handshake.name = "shli13"} : <i32>
    %cs16_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs16_0"} : <>
    %cs16_0c = constant %cs16_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs16_0", value = 24 : i32} : <>, <i32>
    %518 = shrsi %517, %cs16_0c {handshake.bb = 11 : ui32, handshake.name = "shrsi10"} : <i32>
    %cs15_0s = source {handshake.bb = 11 : ui32, handshake.name = "source_cs15_0"} : <>
    %cs15_0c = constant %cs15_0s {handshake.bb = 11 : ui32, handshake.name = "constant_cs15_0", value = 1 : i32} : <>, <i32>
    %519 = addi %518, %cs15_0c {handshake.bb = 11 : ui32, handshake.name = "addi13"} : <i32>
    %520 = select %515[%519, %516] {handshake.bb = 11 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %521 = addi %512, %520 {handshake.bb = 11 : ui32, handshake.name = "addi14"} : <i32>
    %522 = addi %483#1, %497 {handshake.bb = 11 : ui32, handshake.name = "addi15"} : <i32>
    %523 = xori %522, %479#2 {handshake.bb = 11 : ui32, handshake.name = "xori8"} : <i32>
    %524 = addi %523, %521 {handshake.bb = 11 : ui32, handshake.name = "addi16"} : <i32>
    %525 = xori %524, %494 {handshake.bb = 11 : ui32, handshake.name = "xori9"} : <i32>
    %526 = br %525 {handshake.bb = 11 : ui32, handshake.name = "br69"} : <i32>
    %527 = br %477 {handshake.bb = 11 : ui32, handshake.name = "br70"} : <i32>
    %528 = br %479#1 {handshake.bb = 11 : ui32, handshake.name = "br71"} : <i32>
    %529 = br %483#0 {handshake.bb = 11 : ui32, handshake.name = "br72"} : <i32>
    %530 = br %484 {handshake.bb = 11 : ui32, handshake.name = "br73"} : <i32>
    %531 = br %485 {handshake.bb = 11 : ui32, handshake.name = "br74"} : <i8>
    %532 = br %487#1 {handshake.bb = 11 : ui32, handshake.name = "br75"} : <i32>
    %533 = br %490 {handshake.bb = 11 : ui32, handshake.name = "br76"} : <i32>
    %534 = br %491 {handshake.bb = 11 : ui32, handshake.name = "br77"} : <i32>
    %535 = br %492 {handshake.bb = 11 : ui32, handshake.name = "br78"} : <i1>
    %536 = br %493 {handshake.bb = 11 : ui32, handshake.name = "br79"} : <i4>
    %537 = br %495 {handshake.bb = 11 : ui32, handshake.name = "br80"} : <i32>
    %538 = br %result_158 {handshake.bb = 11 : ui32, handshake.name = "br81"} : <>
    %539 = mux %554#1 [%464, %526] {handshake.bb = 12 : ui32, handshake.name = "mux52"} : <i1>, [<i32>, <i32>] to <i32>
    %540 = mux %554#2 [%465, %527] {handshake.bb = 12 : ui32, handshake.name = "mux53"} : <i1>, [<i32>, <i32>] to <i32>
    %541 = mux %554#3 [%466, %528] {handshake.bb = 12 : ui32, handshake.name = "mux54"} : <i1>, [<i32>, <i32>] to <i32>
    %542 = mux %554#4 [%467, %529] {handshake.bb = 12 : ui32, handshake.name = "mux55"} : <i1>, [<i32>, <i32>] to <i32>
    %543 = mux %554#5 [%468, %530] {handshake.bb = 12 : ui32, handshake.name = "mux56"} : <i1>, [<i32>, <i32>] to <i32>
    %544 = mux %554#6 [%469, %531] {handshake.bb = 12 : ui32, handshake.name = "mux57"} : <i1>, [<i8>, <i8>] to <i8>
    %545 = mux %554#7 [%470, %532] {handshake.bb = 12 : ui32, handshake.name = "mux58"} : <i1>, [<i32>, <i32>] to <i32>
    %546 = mux %554#8 [%471, %533] {handshake.bb = 12 : ui32, handshake.name = "mux59"} : <i1>, [<i32>, <i32>] to <i32>
    %547 = mux %554#9 [%472, %534] {handshake.bb = 12 : ui32, handshake.name = "mux60"} : <i1>, [<i32>, <i32>] to <i32>
    %548 = mux %554#10 [%473, %535] {handshake.bb = 12 : ui32, handshake.name = "mux61"} : <i1>, [<i1>, <i1>] to <i1>
    %549:2 = fork [2] %548 {handshake.bb = 12 : ui32, handshake.name = "fork70"} : <i1>
    %550 = mux %554#0 [%474, %536] {handshake.bb = 12 : ui32, handshake.name = "mux62"} : <i1>, [<i4>, <i4>] to <i4>
    %551 = extui %550 {handshake.bb = 12 : ui32, handshake.name = "extui44"} : <i4> to <i5>
    %552 = constant %556 {handshake.bb = 12 : ui32, handshake.name = "constant33", value = 1 : i5} : <>, <i5>
    %553 = mux %554#11 [%475, %537] {handshake.bb = 12 : ui32, handshake.name = "mux63"} : <i1>, [<i32>, <i32>] to <i32>
    %result_160, %index_161 = control_merge [%476, %538]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %554:12 = fork [12] %index_161 {handshake.bb = 12 : ui32, handshake.name = "fork71"} : <i1>
    %555 = source {handshake.bb = 12 : ui32, handshake.name = "source52"} : <>
    %556 = source {handshake.bb = 12 : ui32, handshake.name = "source53"} : <>
    %557 = addi %551, %552 {handshake.bb = 12 : ui32, handshake.name = "addi17"} : <i5>
    %558:2 = fork [2] %557 {handshake.bb = 12 : ui32, handshake.name = "fork72"} : <i5>
    %559 = trunci %558#0 {handshake.bb = 12 : ui32, handshake.name = "trunci28"} : <i5> to <i4>
    %560 = constant %555 {handshake.bb = 12 : ui32, handshake.name = "constant34", value = 12 : i5} : <>, <i5>
    %561 = cmpi ult, %558#1, %560 {handshake.bb = 12 : ui32, handshake.name = "cmpi19"} : <i5>
    %562 = andi %549#1, %561 {handshake.bb = 12 : ui32, handshake.name = "andi20"} : <i1>
    %563:13 = fork [13] %562 {handshake.bb = 12 : ui32, handshake.name = "fork73"} : <i1>
    %trueResult_162, %falseResult_163 = cond_br %563#0, %559 {handshake.bb = 12 : ui32, handshake.name = "cond_br84"} : <i1>, <i4>
    sink %falseResult_163 {handshake.name = "sink19"} : <i4>
    %trueResult_164, %falseResult_165 = cond_br %563#12, %553 {handshake.bb = 12 : ui32, handshake.name = "cond_br85"} : <i1>, <i32>
    %trueResult_166, %falseResult_167 = cond_br %563#11, %540 {handshake.bb = 12 : ui32, handshake.name = "cond_br86"} : <i1>, <i32>
    %trueResult_168, %falseResult_169 = cond_br %563#10, %541 {handshake.bb = 12 : ui32, handshake.name = "cond_br87"} : <i1>, <i32>
    %trueResult_170, %falseResult_171 = cond_br %563#9, %542 {handshake.bb = 12 : ui32, handshake.name = "cond_br88"} : <i1>, <i32>
    %trueResult_172, %falseResult_173 = cond_br %563#8, %543 {handshake.bb = 12 : ui32, handshake.name = "cond_br89"} : <i1>, <i32>
    %trueResult_174, %falseResult_175 = cond_br %563#7, %544 {handshake.bb = 12 : ui32, handshake.name = "cond_br90"} : <i1>, <i8>
    %trueResult_176, %falseResult_177 = cond_br %563#6, %545 {handshake.bb = 12 : ui32, handshake.name = "cond_br91"} : <i1>, <i32>
    %trueResult_178, %falseResult_179 = cond_br %563#5, %546 {handshake.bb = 12 : ui32, handshake.name = "cond_br92"} : <i1>, <i32>
    %trueResult_180, %falseResult_181 = cond_br %563#4, %547 {handshake.bb = 12 : ui32, handshake.name = "cond_br93"} : <i1>, <i32>
    sink %falseResult_181 {handshake.name = "sink20"} : <i32>
    %trueResult_182, %falseResult_183 = cond_br %563#3, %549#0 {handshake.bb = 12 : ui32, handshake.name = "cond_br94"} : <i1>, <i1>
    sink %falseResult_183 {handshake.name = "sink21"} : <i1>
    %trueResult_184, %falseResult_185 = cond_br %563#2, %result_160 {handshake.bb = 12 : ui32, handshake.name = "cond_br95"} : <i1>, <>
    %trueResult_186, %falseResult_187 = cond_br %563#1, %539 {handshake.bb = 12 : ui32, handshake.name = "cond_br96"} : <i1>, <i32>
    sink %trueResult_186 {handshake.name = "sink22"} : <i32>
    %564 = mux %582#0 [%falseResult_45, %falseResult_165] {handshake.bb = 13 : ui32, handshake.name = "mux64"} : <i1>, [<i32>, <i32>] to <i32>
    %565 = mux %582#1 [%falseResult_67, %falseResult_187] {handshake.bb = 13 : ui32, handshake.name = "mux65"} : <i1>, [<i32>, <i32>] to <i32>
    %566:2 = fork [2] %565 {handshake.bb = 13 : ui32, handshake.name = "fork74"} : <i32>
    %567 = mux %582#2 [%falseResult_47, %falseResult_167] {handshake.bb = 13 : ui32, handshake.name = "mux66"} : <i1>, [<i32>, <i32>] to <i32>
    %568:2 = fork [2] %567 {handshake.bb = 13 : ui32, handshake.name = "fork75"} : <i32>
    %569 = mux %582#3 [%falseResult_49, %falseResult_169] {handshake.bb = 13 : ui32, handshake.name = "mux67"} : <i1>, [<i32>, <i32>] to <i32>
    %570:3 = fork [3] %569 {handshake.bb = 13 : ui32, handshake.name = "fork76"} : <i32>
    %571 = mux %582#4 [%falseResult_51, %falseResult_171] {handshake.bb = 13 : ui32, handshake.name = "mux68"} : <i1>, [<i32>, <i32>] to <i32>
    %572:2 = fork [2] %571 {handshake.bb = 13 : ui32, handshake.name = "fork77"} : <i32>
    %573 = trunci %572#0 {handshake.bb = 13 : ui32, handshake.name = "trunci29"} : <i32> to <i16>
    %575 = mux %582#5 [%falseResult_53, %falseResult_173] {handshake.bb = 13 : ui32, handshake.name = "mux69"} : <i1>, [<i32>, <i32>] to <i32>
    %576 = mux %582#6 [%falseResult_55, %falseResult_175] {handshake.bb = 13 : ui32, handshake.name = "mux70"} : <i1>, [<i8>, <i8>] to <i8>
    %577 = mux %582#7 [%falseResult_57, %falseResult_177] {handshake.bb = 13 : ui32, handshake.name = "mux71"} : <i1>, [<i32>, <i32>] to <i32>
    %578:2 = fork [2] %577 {handshake.bb = 13 : ui32, handshake.name = "fork78"} : <i32>
    %579 = trunci %578#0 {handshake.bb = 13 : ui32, handshake.name = "trunci30"} : <i32> to <i16>
    %580 = constant %585 {handshake.bb = 13 : ui32, handshake.name = "constant120", value = -1 : i16} : <>, <i16>
    %581 = mux %582#8 [%falseResult_59, %falseResult_179] {handshake.bb = 13 : ui32, handshake.name = "mux72"} : <i1>, [<i32>, <i32>] to <i32>
    %result_188, %index_189 = control_merge [%falseResult_65, %falseResult_185]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>] to <>, <i1>
    %582:9 = fork [9] %index_189 {handshake.bb = 13 : ui32, handshake.name = "fork79"} : <i1>
    %583 = source {handshake.bb = 13 : ui32, handshake.name = "source54"} : <>
    %584 = constant %583 {handshake.bb = 13 : ui32, handshake.name = "constant89", value = -16 : i32} : <>, <i32>
    %585 = source {handshake.bb = 13 : ui32, handshake.name = "source55"} : <>
    %587 = source {handshake.bb = 13 : ui32, handshake.name = "source56"} : <>
    %588 = constant %587 {handshake.bb = 13 : ui32, handshake.name = "constant91", value = 9 : i32} : <>, <i32>
    %cs19_1s = source {handshake.bb = 13 : ui32, handshake.name = "source_cs19_1"} : <>
    %cs19_1c = constant %cs19_1s {handshake.bb = 13 : ui32, handshake.name = "constant_cs19_1", value = 24 : i32} : <>, <i32>
    %595 = shli %570#2, %cs19_1c {handshake.bb = 13 : ui32, handshake.name = "shli14"} : <i32>
    %cs19_0s = source {handshake.bb = 13 : ui32, handshake.name = "source_cs19_0"} : <>
    %cs19_0c = constant %cs19_0s {handshake.bb = 13 : ui32, handshake.name = "constant_cs19_0", value = 24 : i32} : <>, <i32>
    %596 = shrsi %595, %cs19_0c {handshake.bb = 13 : ui32, handshake.name = "shrsi11"} : <i32>
    %597 = addi %564, %596 {handshake.bb = 13 : ui32, handshake.name = "addi18"} : <i32>
    %cs17_0s = source {handshake.bb = 13 : ui32, handshake.name = "source_cs17_0"} : <>
    %cs17_0c = constant %cs17_0s {handshake.bb = 13 : ui32, handshake.name = "constant_cs17_0", value = -1 : i16} : <>, <i16>
    %598 = andi %573, %cs17_0c {handshake.bb = 13 : ui32, handshake.name = "andi21"} : <i16>
    %599 = extui %598 {handshake.bb = 13 : ui32, handshake.name = "extui45"} : <i16> to <i32>
    %600 = addi %597, %599 {handshake.bb = 13 : ui32, handshake.name = "addi19"} : <i32>
    %cs18_1s = source {handshake.bb = 13 : ui32, handshake.name = "source_cs18_1"} : <>
    %cs18_1c = constant %cs18_1s {handshake.bb = 13 : ui32, handshake.name = "constant_cs18_1", value = 1 : i32} : <>, <i32>
    %601 = shrsi %600, %cs18_1c {handshake.bb = 13 : ui32, handshake.name = "shrsi12"} : <i32>
    %602 = cmpi slt, %570#1, %584 {handshake.bb = 13 : ui32, handshake.name = "cmpi20"} : <i32>
    %603 = andi %579, %580 {handshake.bb = 13 : ui32, handshake.name = "andi22"} : <i16>
    %604 = extui %603 {handshake.bb = 13 : ui32, handshake.name = "extui46"} : <i16> to <i32>
    %605 = select %602[%604, %566#1] {handshake.bb = 13 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %606 = shrui %605, %588 {handshake.bb = 13 : ui32, handshake.name = "shrui6"} : <i32>
    %cs18_0s = source {handshake.bb = 13 : ui32, handshake.name = "source_cs18_0"} : <>
    %cs18_0c = constant %cs18_0s {handshake.bb = 13 : ui32, handshake.name = "constant_cs18_0", value = 1 : i32} : <>, <i32>
    %607 = addi %581, %cs18_0c {handshake.bb = 13 : ui32, handshake.name = "addi20"} : <i32>
    %608:2 = fork [2] %607 {handshake.bb = 13 : ui32, handshake.name = "fork83"} : <i32>
    %609 = cmpi slt, %608#1, %568#1 {handshake.bb = 13 : ui32, handshake.name = "cmpi21"} : <i32>
    %610:11 = fork [11] %609 {handshake.bb = 13 : ui32, handshake.name = "fork84"} : <i1>
    %trueResult_190, %falseResult_191 = cond_br %610#10, %566#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br97"} : <i1>, <i32>
    sink %falseResult_191 {handshake.name = "sink23"} : <i32>
    %trueResult_192, %falseResult_193 = cond_br %610#9, %606 {handshake.bb = 13 : ui32, handshake.name = "cond_br98"} : <i1>, <i32>
    %trueResult_194, %falseResult_195 = cond_br %610#8, %608#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br99"} : <i1>, <i32>
    sink %falseResult_195 {handshake.name = "sink24"} : <i32>
    %trueResult_196, %falseResult_197 = cond_br %610#7, %568#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br100"} : <i1>, <i32>
    %trueResult_198, %falseResult_199 = cond_br %610#6, %570#0 {handshake.bb = 13 : ui32, handshake.name = "cond_br101"} : <i1>, <i32>
    %trueResult_200, %falseResult_201 = cond_br %610#5, %572#1 {handshake.bb = 13 : ui32, handshake.name = "cond_br102"} : <i1>, <i32>
    %trueResult_202, %falseResult_203 = cond_br %610#4, %575 {handshake.bb = 13 : ui32, handshake.name = "cond_br103"} : <i1>, <i32>
    %trueResult_204, %falseResult_205 = cond_br %610#3, %576 {handshake.bb = 13 : ui32, handshake.name = "cond_br104"} : <i1>, <i8>
    %611 = trunci %falseResult_205 {handshake.bb = 13 : ui32, handshake.name = "trunci31"} : <i8> to <i2>
    %trueResult_206, %falseResult_207 = cond_br %610#2, %578#1 {handshake.bb = 13 : ui32, handshake.name = "cond_br105"} : <i1>, <i32>
    %trueResult_208, %falseResult_209 = cond_br %610#1, %result_188 {handshake.bb = 13 : ui32, handshake.name = "cond_br106"} : <i1>, <>
    %trueResult_210, %falseResult_211 = cond_br %610#0, %601 {handshake.bb = 13 : ui32, handshake.name = "cond_br107"} : <i1>, <i32>
    sink %trueResult_210 {handshake.name = "sink25"} : <i32>
    %612 = mux %628#1 [%falseResult_21, %falseResult_193] {handshake.bb = 14 : ui32, handshake.name = "mux73"} : <i1>, [<i32>, <i32>] to <i32>
    %613 = mux %628#2 [%falseResult_39, %falseResult_211] {handshake.bb = 14 : ui32, handshake.name = "mux74"} : <i1>, [<i32>, <i32>] to <i32>
    %614:2 = fork [2] %613 {handshake.bb = 14 : ui32, handshake.name = "fork85"} : <i32>
    %615 = mux %628#3 [%falseResult_25, %falseResult_197] {handshake.bb = 14 : ui32, handshake.name = "mux75"} : <i1>, [<i32>, <i32>] to <i32>
    %616 = mux %628#4 [%falseResult_27, %falseResult_199] {handshake.bb = 14 : ui32, handshake.name = "mux76"} : <i1>, [<i32>, <i32>] to <i32>
    %617:3 = fork [3] %616 {handshake.bb = 14 : ui32, handshake.name = "fork86"} : <i32>
    %618 = trunci %617#0 {handshake.bb = 14 : ui32, handshake.name = "trunci32"} : <i32> to <i4>
    %619 = constant %631 {handshake.bb = 14 : ui32, handshake.name = "constant121", value = -1 : i4} : <>, <i4>
    %620 = mux %628#5 [%falseResult_29, %falseResult_201] {handshake.bb = 14 : ui32, handshake.name = "mux77"} : <i1>, [<i32>, <i32>] to <i32>
    %621:2 = fork [2] %620 {handshake.bb = 14 : ui32, handshake.name = "fork87"} : <i32>
    %622 = trunci %621#0 {handshake.bb = 14 : ui32, handshake.name = "trunci33"} : <i32> to <i8>
    %623 = mux %628#6 [%falseResult_31, %falseResult_203] {handshake.bb = 14 : ui32, handshake.name = "mux78"} : <i1>, [<i32>, <i32>] to <i32>
    %624 = mux %628#0 [%41, %611] {handshake.bb = 14 : ui32, handshake.name = "mux79"} : <i1>, [<i2>, <i2>] to <i2>
    %625 = constant %630 {handshake.bb = 14 : ui32, handshake.name = "constant122", value = -1 : i2} : <>, <i2>
    %626 = mux %628#7 [%falseResult_35, %falseResult_207] {handshake.bb = 14 : ui32, handshake.name = "mux80"} : <i1>, [<i32>, <i32>] to <i32>
    %627:2 = fork [2] %626 {handshake.bb = 14 : ui32, handshake.name = "fork88"} : <i32>
    %result_212, %index_213 = control_merge [%falseResult_37, %falseResult_209]  {handshake.bb = 14 : ui32, handshake.name = "control_merge13"} : [<>, <>] to <>, <i1>
    %628:8 = fork [8] %index_213 {handshake.bb = 14 : ui32, handshake.name = "fork89"} : <i1>
    %629:3 = fork [3] %result_212 {handshake.bb = 14 : ui32, handshake.name = "fork90"} : <>
    %630 = source {handshake.bb = 14 : ui32, handshake.name = "source59"} : <>
    %631 = source {handshake.bb = 14 : ui32, handshake.name = "source60"} : <>
    %632 = source {handshake.bb = 14 : ui32, handshake.name = "source61"} : <>
    %633 = constant %632 {handshake.bb = 14 : ui32, handshake.name = "constant96", value = 1 : i32} : <>, <i32>
    %cs20_1s = source {handshake.bb = 14 : ui32, handshake.name = "source_cs20_1"} : <>
    %cs20_1c = constant %cs20_1s {handshake.bb = 14 : ui32, handshake.name = "constant_cs20_1", value = 16 : i32} : <>, <i32>
    %637 = shli %627#1, %cs20_1c {handshake.bb = 14 : ui32, handshake.name = "shli15"} : <i32>
    %cs20_0s = source {handshake.bb = 14 : ui32, handshake.name = "source_cs20_0"} : <>
    %cs20_0c = constant %cs20_0s {handshake.bb = 14 : ui32, handshake.name = "constant_cs20_0", value = 16 : i32} : <>, <i32>
    %638 = shrsi %637, %cs20_0c {handshake.bb = 14 : ui32, handshake.name = "shrsi13"} : <i32>
    %639 = andi %624, %625 {handshake.bb = 14 : ui32, handshake.name = "andi23"} : <i2>
    %640 = extui %639 {handshake.bb = 14 : ui32, handshake.name = "extui8"} : <i2> to <i32>
    %641 = xori %640, %617#2 {handshake.bb = 14 : ui32, handshake.name = "xori10"} : <i32>
    %642 = trunci %641 {handshake.bb = 14 : ui32, handshake.name = "trunci34"} : <i32> to <i8>
    %643 = subi %622, %642 {handshake.bb = 14 : ui32, handshake.name = "subi3"} : <i8>
    %644 = andi %618, %619 {handshake.bb = 14 : ui32, handshake.name = "andi24"} : <i4>
    %645:2 = fork [2] %644 {handshake.bb = 14 : ui32, handshake.name = "fork92"} : <i4>
    %646 = cmpi ne, %614#1, %633 {handshake.bb = 14 : ui32, handshake.name = "cmpi22"} : <i32>
    %647 = constant %629#0 {handshake.bb = 14 : ui32, handshake.name = "constant123", value = 0 : i4} : <>, <i4>
    %648 = cmpi ugt, %645#1, %647 {handshake.bb = 14 : ui32, handshake.name = "cmpi23"} : <i4>
    %649 = andi %646, %648 {handshake.bb = 14 : ui32, handshake.name = "andi25"} : <i1>
    %650:12 = fork [12] %649 {handshake.bb = 14 : ui32, handshake.name = "fork93"} : <i1>
    %651 = constant %629#1 {handshake.bb = 14 : ui32, handshake.name = "constant124", value = false} : <>, <i1>
    %trueResult_214, %falseResult_215 = cond_br %650#1, %651 {handshake.bb = 14 : ui32, handshake.name = "cond_br108"} : <i1>, <i1>
    sink %falseResult_215 {handshake.name = "sink26"} : <i1>
    %652 = extui %trueResult_214 {handshake.bb = 14 : ui32, handshake.name = "extui47"} : <i1> to <i4>
    %trueResult_216, %falseResult_217 = cond_br %650#11, %614#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br109"} : <i1>, <i32>
    %trueResult_218, %falseResult_219 = cond_br %650#10, %643 {handshake.bb = 14 : ui32, handshake.name = "cond_br110"} : <i1>, <i8>
    %trueResult_220, %falseResult_221 = cond_br %650#9, %615 {handshake.bb = 14 : ui32, handshake.name = "cond_br111"} : <i1>, <i32>
    %trueResult_222, %falseResult_223 = cond_br %650#8, %617#1 {handshake.bb = 14 : ui32, handshake.name = "cond_br112"} : <i1>, <i32>
    %trueResult_224, %falseResult_225 = cond_br %650#7, %621#1 {handshake.bb = 14 : ui32, handshake.name = "cond_br113"} : <i1>, <i32>
    %trueResult_226, %falseResult_227 = cond_br %650#6, %623 {handshake.bb = 14 : ui32, handshake.name = "cond_br114"} : <i1>, <i32>
    %trueResult_228, %falseResult_229 = cond_br %650#5, %627#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br115"} : <i1>, <i32>
    %trueResult_230, %falseResult_231 = cond_br %650#0, %645#0 {handshake.bb = 14 : ui32, handshake.name = "cond_br116"} : <i1>, <i4>
    sink %falseResult_231 {handshake.name = "sink27"} : <i4>
    %trueResult_232, %falseResult_233 = cond_br %650#4, %629#2 {handshake.bb = 14 : ui32, handshake.name = "cond_br117"} : <i1>, <>
    %trueResult_234, %falseResult_235 = cond_br %650#3, %612 {handshake.bb = 14 : ui32, handshake.name = "cond_br118"} : <i1>, <i32>
    sink %trueResult_234 {handshake.name = "sink28"} : <i32>
    %trueResult_236, %falseResult_237 = cond_br %650#2, %638 {handshake.bb = 14 : ui32, handshake.name = "cond_br119"} : <i1>, <i32>
    sink %trueResult_236 {handshake.name = "sink29"} : <i32>
    %653 = mux %671#0 [%652, %trueResult_300] {handshake.bb = 15 : ui32, handshake.name = "mux81"} : <i1>, [<i4>, <i4>] to <i4>
    %654 = mux %671#2 [%trueResult_216, %trueResult_302] {handshake.bb = 15 : ui32, handshake.name = "mux82"} : <i1>, [<i32>, <i32>] to <i32>
    %655 = mux %671#3 [%trueResult_218, %trueResult_304] {handshake.bb = 15 : ui32, handshake.name = "mux83"} : <i1>, [<i8>, <i8>] to <i8>
    %656:3 = fork [3] %655 {handshake.bb = 15 : ui32, handshake.name = "fork94"} : <i8>
    %657 = mux %671#4 [%trueResult_220, %trueResult_306] {handshake.bb = 15 : ui32, handshake.name = "mux84"} : <i1>, [<i32>, <i32>] to <i32>
    %658 = mux %671#5 [%trueResult_222, %trueResult_308] {handshake.bb = 15 : ui32, handshake.name = "mux85"} : <i1>, [<i32>, <i32>] to <i32>
    %659:6 = fork [6] %658 {handshake.bb = 15 : ui32, handshake.name = "fork95"} : <i32>
    %660 = trunci %659#0 {handshake.bb = 15 : ui32, handshake.name = "trunci35"} : <i32> to <i8>
    %661 = constant %681 {handshake.bb = 15 : ui32, handshake.name = "constant125", value = -1 : i8} : <>, <i8>
    %662 = trunci %659#1 {handshake.bb = 15 : ui32, handshake.name = "trunci36"} : <i32> to <i4>
    %663 = constant %674 {handshake.bb = 15 : ui32, handshake.name = "constant126", value = -1 : i4} : <>, <i4>
    %664 = mux %671#6 [%trueResult_224, %trueResult_310] {handshake.bb = 15 : ui32, handshake.name = "mux86"} : <i1>, [<i32>, <i32>] to <i32>
    %665:5 = fork [5] %664 {handshake.bb = 15 : ui32, handshake.name = "fork96"} : <i32>
    %666 = trunci %665#0 {handshake.bb = 15 : ui32, handshake.name = "trunci37"} : <i32> to <i16>
    %667 = constant %677 {handshake.bb = 15 : ui32, handshake.name = "constant127", value = -1 : i16} : <>, <i16>
    %668 = mux %671#7 [%trueResult_226, %trueResult_312] {handshake.bb = 15 : ui32, handshake.name = "mux87"} : <i1>, [<i32>, <i32>] to <i32>
    %669 = mux %671#8 [%trueResult_228, %trueResult_314] {handshake.bb = 15 : ui32, handshake.name = "mux88"} : <i1>, [<i32>, <i32>] to <i32>
    %670 = mux %671#1 [%trueResult_230, %trueResult_316] {handshake.bb = 15 : ui32, handshake.name = "mux89"} : <i1>, [<i4>, <i4>] to <i4>
    %result_238, %index_239 = control_merge [%trueResult_232, %trueResult_318]  {handshake.bb = 15 : ui32, handshake.name = "control_merge14"} : [<>, <>] to <>, <i1>
    %671:9 = fork [9] %index_239 {handshake.bb = 15 : ui32, handshake.name = "fork97"} : <i1>
    %672:3 = fork [3] %result_238 {handshake.bb = 15 : ui32, handshake.name = "fork98"} : <>
    %673 = source {handshake.bb = 15 : ui32, handshake.name = "source63"} : <>
    %674 = source {handshake.bb = 15 : ui32, handshake.name = "source64"} : <>
    %675 = source {handshake.bb = 15 : ui32, handshake.name = "source65"} : <>
    %676 = constant %675 {handshake.bb = 15 : ui32, handshake.name = "constant101", value = 4 : i32} : <>, <i32>
    %677 = source {handshake.bb = 15 : ui32, handshake.name = "source66"} : <>
    %681 = source {handshake.bb = 15 : ui32, handshake.name = "source68"} : <>
    %682 = shli %654, %676 {handshake.bb = 15 : ui32, handshake.name = "shli16"} : <i32>
    %683 = extui %656#2 {handshake.bb = 15 : ui32, handshake.name = "extui10"} : <i8> to <i32>
    %684 = ori %683, %665#4 {handshake.bb = 15 : ui32, handshake.name = "ori1"} : <i32>
    %685 = addi %682, %684 {handshake.bb = 15 : ui32, handshake.name = "addi21"} : <i32>
    %686 = addi %685, %659#5 {handshake.bb = 15 : ui32, handshake.name = "addi22"} : <i32>
    %687:2 = fork [2] %686 {handshake.bb = 15 : ui32, handshake.name = "fork100"} : <i32>
    %688 = andi %666, %667 {handshake.bb = 15 : ui32, handshake.name = "andi26"} : <i16>
    %689 = extui %688 {handshake.bb = 15 : ui32, handshake.name = "extui48"} : <i16> to <i32>
    %690 = extui %656#1 {handshake.bb = 15 : ui32, handshake.name = "extui11"} : <i8> to <i32>
    %691 = andi %660, %661 {handshake.bb = 15 : ui32, handshake.name = "andi27"} : <i8>
    %692 = extui %691 {handshake.bb = 15 : ui32, handshake.name = "extui49"} : <i8> to <i32>
    %693 = cmpi eq, %692, %665#3 {handshake.bb = 15 : ui32, handshake.name = "cmpi24"} : <i32>
    %cs21_1s = source {handshake.bb = 15 : ui32, handshake.name = "source_cs21_1"} : <>
    %cs21_1c = constant %cs21_1s {handshake.bb = 15 : ui32, handshake.name = "constant_cs21_1", value = 24 : i32} : <>, <i32>
    %694 = shli %665#2, %cs21_1c {handshake.bb = 15 : ui32, handshake.name = "shli17"} : <i32>
    %cs21_0s = source {handshake.bb = 15 : ui32, handshake.name = "source_cs21_0"} : <>
    %cs21_0c = constant %cs21_0s {handshake.bb = 15 : ui32, handshake.name = "constant_cs21_0", value = 24 : i32} : <>, <i32>
    %695 = shrsi %694, %cs21_0c {handshake.bb = 15 : ui32, handshake.name = "shrsi14"} : <i32>
    %696 = select %693[%695, %687#1] {handshake.bb = 15 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %697 = addi %696, %690 {handshake.bb = 15 : ui32, handshake.name = "addi23"} : <i32>
    %698 = addi %689, %697 {handshake.bb = 15 : ui32, handshake.name = "addi24"} : <i32>
    %699 = andi %662, %663 {handshake.bb = 15 : ui32, handshake.name = "andi28"} : <i4>
    %700:2 = fork [2] %699 {handshake.bb = 15 : ui32, handshake.name = "fork101"} : <i4>
    %701 = constant %673 {handshake.bb = 15 : ui32, handshake.name = "constant128", value = 7 : i32} : <>, <i32>
    %702 = cmpi ugt, %659#2, %701 {handshake.bb = 15 : ui32, handshake.name = "cmpi25"} : <i32>
    %703 = constant %672#0 {handshake.bb = 15 : ui32, handshake.name = "constant129", value = 0 : i4} : <>, <i4>
    %704 = cmpi ugt, %700#1, %703 {handshake.bb = 15 : ui32, handshake.name = "cmpi26"} : <i4>
    %705 = andi %702, %704 {handshake.bb = 15 : ui32, handshake.name = "andi29"} : <i1>
    %706:14 = fork [14] %705 {handshake.bb = 15 : ui32, handshake.name = "fork102"} : <i1>
    %707 = constant %672#1 {handshake.bb = 15 : ui32, handshake.name = "constant130", value = false} : <>, <i1>
    %trueResult_240, %falseResult_241 = cond_br %706#3, %707 {handshake.bb = 15 : ui32, handshake.name = "cond_br120"} : <i1>, <i1>
    sink %falseResult_241 {handshake.name = "sink30"} : <i1>
    %708 = extui %trueResult_240 {handshake.bb = 15 : ui32, handshake.name = "extui50"} : <i1> to <i32>
    %trueResult_242, %falseResult_243 = cond_br %706#4, %659#3 {handshake.bb = 15 : ui32, handshake.name = "cond_br121"} : <i1>, <i32>
    %709 = extui %trueResult_242 {handshake.bb = 16 : ui32, handshake.name = "extui51"} : <i32> to <i33>
    %trueResult_244, %falseResult_245 = cond_br %706#13, %657 {handshake.bb = 15 : ui32, handshake.name = "cond_br122"} : <i1>, <i32>
    %trueResult_246, %falseResult_247 = cond_br %706#12, %659#4 {handshake.bb = 15 : ui32, handshake.name = "cond_br123"} : <i1>, <i32>
    %trueResult_248, %falseResult_249 = cond_br %706#11, %665#1 {handshake.bb = 15 : ui32, handshake.name = "cond_br124"} : <i1>, <i32>
    %trueResult_250, %falseResult_251 = cond_br %706#10, %668 {handshake.bb = 15 : ui32, handshake.name = "cond_br125"} : <i1>, <i32>
    %trueResult_252, %falseResult_253 = cond_br %706#9, %669 {handshake.bb = 15 : ui32, handshake.name = "cond_br126"} : <i1>, <i32>
    %trueResult_254, %falseResult_255 = cond_br %706#1, %670 {handshake.bb = 15 : ui32, handshake.name = "cond_br127"} : <i1>, <i4>
    %trueResult_256, %falseResult_257 = cond_br %706#0, %653 {handshake.bb = 15 : ui32, handshake.name = "cond_br128"} : <i1>, <i4>
    %trueResult_258, %falseResult_259 = cond_br %706#8, %687#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br129"} : <i1>, <i32>
    %trueResult_260, %falseResult_261 = cond_br %706#2, %700#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br130"} : <i1>, <i4>
    sink %falseResult_261 {handshake.name = "sink31"} : <i4>
    %trueResult_262, %falseResult_263 = cond_br %706#7, %672#2 {handshake.bb = 15 : ui32, handshake.name = "cond_br131"} : <i1>, <>
    %trueResult_264, %falseResult_265 = cond_br %706#6, %698 {handshake.bb = 15 : ui32, handshake.name = "cond_br132"} : <i1>, <i32>
    sink %trueResult_264 {handshake.name = "sink32"} : <i32>
    %trueResult_266, %falseResult_267 = cond_br %706#5, %656#0 {handshake.bb = 15 : ui32, handshake.name = "cond_br133"} : <i1>, <i8>
    sink %trueResult_266 {handshake.name = "sink33"} : <i8>
    %710 = mux %751#4 [%708, %trueResult_270] {handshake.bb = 16 : ui32, handshake.name = "mux90"} : <i1>, [<i32>, <i32>] to <i32>
    %711:6 = fork [6] %710 {handshake.bb = 16 : ui32, handshake.name = "fork103"} : <i32>
    %712 = mux %751#3 [%709, %trueResult_272] {handshake.bb = 16 : ui32, handshake.name = "mux91"} : <i1>, [<i33>, <i33>] to <i33>
    %713:3 = fork [3] %712 {handshake.bb = 16 : ui32, handshake.name = "fork104"} : <i33>
    %714 = trunci %713#0 {handshake.bb = 16 : ui32, handshake.name = "trunci38"} : <i33> to <i8>
    %715 = trunci %713#1 {handshake.bb = 16 : ui32, handshake.name = "trunci39"} : <i33> to <i8>
    %716 = extsi %713#2 {handshake.bb = 16 : ui32, handshake.name = "extsi4"} : <i33> to <i64>
    %717:2 = fork [2] %716 {handshake.bb = 16 : ui32, handshake.name = "fork105"} : <i64>
    %718 = mux %751#5 [%trueResult_244, %trueResult_274] {handshake.bb = 16 : ui32, handshake.name = "mux92"} : <i1>, [<i32>, <i32>] to <i32>
    %719 = mux %751#6 [%trueResult_246, %trueResult_276] {handshake.bb = 16 : ui32, handshake.name = "mux93"} : <i1>, [<i32>, <i32>] to <i32>
    %720:9 = fork [9] %719 {handshake.bb = 16 : ui32, handshake.name = "fork106"} : <i32>
    %721 = trunci %720#0 {handshake.bb = 16 : ui32, handshake.name = "trunci40"} : <i32> to <i8>
    %723 = trunci %720#1 {handshake.bb = 16 : ui32, handshake.name = "trunci41"} : <i32> to <i8>
    %725 = trunci %720#2 {handshake.bb = 16 : ui32, handshake.name = "trunci42"} : <i32> to <i8>
    %727 = trunci %720#3 {handshake.bb = 16 : ui32, handshake.name = "trunci43"} : <i32> to <i8>
    %728 = constant %768 {handshake.bb = 16 : ui32, handshake.name = "constant134", value = -1 : i8} : <>, <i8>
    %729 = mux %751#7 [%trueResult_248, %trueResult_278] {handshake.bb = 16 : ui32, handshake.name = "mux94"} : <i1>, [<i32>, <i32>] to <i32>
    %730 = mux %751#8 [%trueResult_250, %trueResult_280] {handshake.bb = 16 : ui32, handshake.name = "mux95"} : <i1>, [<i32>, <i32>] to <i32>
    %731 = mux %751#9 [%trueResult_252, %trueResult_282] {handshake.bb = 16 : ui32, handshake.name = "mux96"} : <i1>, [<i32>, <i32>] to <i32>
    %732:13 = fork [13] %731 {handshake.bb = 16 : ui32, handshake.name = "fork107"} : <i32>
    %733 = trunci %732#0 {handshake.bb = 16 : ui32, handshake.name = "trunci44"} : <i32> to <i1>
    %735 = trunci %732#1 {handshake.bb = 16 : ui32, handshake.name = "trunci45"} : <i32> to <i1>
    %737 = trunci %732#2 {handshake.bb = 16 : ui32, handshake.name = "trunci46"} : <i32> to <i1>
    %739 = trunci %732#3 {handshake.bb = 16 : ui32, handshake.name = "trunci47"} : <i32> to <i1>
    %741 = mux %751#1 [%trueResult_254, %trueResult_284] {handshake.bb = 16 : ui32, handshake.name = "mux97"} : <i1>, [<i4>, <i4>] to <i4>
    %742 = mux %751#0 [%trueResult_256, %trueResult_286] {handshake.bb = 16 : ui32, handshake.name = "mux98"} : <i1>, [<i4>, <i4>] to <i4>
    %743:2 = fork [2] %742 {handshake.bb = 16 : ui32, handshake.name = "fork108"} : <i4>
    %744 = extui %743#1 {handshake.bb = 16 : ui32, handshake.name = "extui52"} : <i4> to <i32>
    %745:8 = fork [8] %744 {handshake.bb = 16 : ui32, handshake.name = "fork109"} : <i32>
    %746 = mux %751#10 [%trueResult_258, %trueResult_288] {handshake.bb = 16 : ui32, handshake.name = "mux99"} : <i1>, [<i32>, <i32>] to <i32>
    %747 = mux %751#2 [%trueResult_260, %trueResult_290] {handshake.bb = 16 : ui32, handshake.name = "mux100"} : <i1>, [<i4>, <i4>] to <i4>
    %748:2 = fork [2] %747 {handshake.bb = 16 : ui32, handshake.name = "fork110"} : <i4>
    %749 = extui %748#1 {handshake.bb = 16 : ui32, handshake.name = "extui53"} : <i4> to <i32>
    %750:4 = fork [4] %749 {handshake.bb = 16 : ui32, handshake.name = "fork111"} : <i32>
    %result_268, %index_269 = control_merge [%trueResult_262, %trueResult_292]  {handshake.bb = 16 : ui32, handshake.name = "control_merge15"} : [<>, <>] to <>, <i1>
    %751:11 = fork [11] %index_269 {handshake.bb = 16 : ui32, handshake.name = "fork112"} : <i1>
    %752 = source {handshake.bb = 16 : ui32, handshake.name = "source69"} : <>
    %754 = source {handshake.bb = 16 : ui32, handshake.name = "source70"} : <>
    %756 = source {handshake.bb = 16 : ui32, handshake.name = "source71"} : <>
    %757 = constant %756 {handshake.bb = 16 : ui32, handshake.name = "constant108", value = 4 : i32} : <>, <i32>
    %768 = source {handshake.bb = 16 : ui32, handshake.name = "source75"} : <>
    %770 = source {handshake.bb = 16 : ui32, handshake.name = "source76"} : <>
    %775 = source {handshake.bb = 16 : ui32, handshake.name = "source78"} : <>
    %776 = constant %775 {handshake.bb = 16 : ui32, handshake.name = "constant115", value = 2 : i32} : <>, <i32>
    %cs29_3s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs29_3"} : <>
    %cs29_3c = constant %cs29_3s {handshake.bb = 16 : ui32, handshake.name = "constant_cs29_3", value = 1 : i64} : <>, <i64>
    %780 = shli %717#0, %cs29_3c {handshake.bb = 16 : ui32, handshake.name = "shli26"} : <i64>
    %781 = trunci %780 {handshake.bb = 16 : ui32, handshake.name = "trunci48"} : <i64> to <i8>
    %cs33_3s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs33_3"} : <>
    %cs33_3c = constant %cs33_3s {handshake.bb = 16 : ui32, handshake.name = "constant_cs33_3", value = 2 : i64} : <>, <i64>
    %782 = shli %717#1, %cs33_3c {handshake.bb = 16 : ui32, handshake.name = "shli27"} : <i64>
    %783 = trunci %782 {handshake.bb = 16 : ui32, handshake.name = "trunci49"} : <i64> to <i8>
    %784 = addi %781, %783 {handshake.bb = 16 : ui32, handshake.name = "addi34"} : <i8>
    %785 = addi %714, %784 {handshake.bb = 16 : ui32, handshake.name = "addi39"} : <i8>
    %cs34_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs34_0"} : <>
    %cs34_0c = constant %cs34_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs34_0", value = -53 : i8} : <>, <i8>
    %787 = addi %785, %cs34_0c {handshake.bb = 16 : ui32, handshake.name = "addi25"} : <i8>
    %788 = addi %715, %787 {handshake.bb = 16 : ui32, handshake.name = "addi26"} : <i8>
    %cs25_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs25_0"} : <>
    %cs25_0c = constant %cs25_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs25_0", value = true} : <>, <i1>
    %789 = andi %733, %cs25_0c {handshake.bb = 16 : ui32, handshake.name = "andi30"} : <i1>
    %cs35_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs35_0"} : <>
    %cs35_0c = constant %cs35_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs35_0", value = false} : <>, <i1>
    %791 = cmpi eq, %789, %cs35_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi27"} : <i1>
    %cs30_8s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_8"} : <>
    %cs30_8c = constant %cs30_8s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_8", value = 1 : i32} : <>, <i32>
    %792 = shrui %732#12, %cs30_8c {handshake.bb = 16 : ui32, handshake.name = "shrui7"} : <i32>
    %cs30_7s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_7"} : <>
    %cs30_7c = constant %cs30_7s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_7", value = 1 : i32} : <>, <i32>
    %793 = addi %720#8, %cs30_7c {handshake.bb = 16 : ui32, handshake.name = "addi27"} : <i32>
    %794 = select %791[%792, %793] {handshake.bb = 16 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %cs32_4s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs32_4"} : <>
    %cs32_4c = constant %cs32_4s {handshake.bb = 16 : ui32, handshake.name = "constant_cs32_4", value = 3 : i32} : <>, <i32>
    %795 = shli %711#5, %cs32_4c {handshake.bb = 16 : ui32, handshake.name = "shli18"} : <i32>
    %796 = ori %794, %795 {handshake.bb = 16 : ui32, handshake.name = "ori2"} : <i32>
    %797 = extui %796 {handshake.bb = 16 : ui32, handshake.name = "extui54"} : <i32> to <i33>
    %798 = addi %745#0, %732#11 {handshake.bb = 16 : ui32, handshake.name = "addi28"} : <i32>
    %cs31_7s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_7"} : <>
    %cs31_7c = constant %cs31_7s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_7", value = 24 : i32} : <>, <i32>
    %799 = shli %745#1, %cs31_7c {handshake.bb = 16 : ui32, handshake.name = "shli19"} : <i32>
    %cs31_6s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_6"} : <>
    %cs31_6c = constant %cs31_6s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_6", value = 24 : i32} : <>, <i32>
    %800 = shrsi %799, %cs31_6c {handshake.bb = 16 : ui32, handshake.name = "shrsi15"} : <i32>
    %801 = subi %711#4, %800 {handshake.bb = 16 : ui32, handshake.name = "subi4"} : <i32>
    %802 = xori %798, %801 {handshake.bb = 16 : ui32, handshake.name = "xori11"} : <i32>
    %803 = extui %802 {handshake.bb = 16 : ui32, handshake.name = "extui55"} : <i32> to <i33>
    %804 = subi %797, %803 {handshake.bb = 16 : ui32, handshake.name = "subi5"} : <i33>
    %805:5 = fork [5] %804 {handshake.bb = 16 : ui32, handshake.name = "fork123"} : <i33>
    %806 = trunci %805#0 {handshake.bb = 16 : ui32, handshake.name = "trunci50"} : <i33> to <i8>
    %807 = trunci %805#1 {handshake.bb = 16 : ui32, handshake.name = "trunci51"} : <i33> to <i8>
    %808 = extsi %805#4 {handshake.bb = 16 : ui32, handshake.name = "extsi5"} : <i33> to <i64>
    %809:2 = fork [2] %808 {handshake.bb = 16 : ui32, handshake.name = "fork124"} : <i64>
    %cs22_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs22_0"} : <>
    %cs22_0c = constant %cs22_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs22_0", value = -1 : i8} : <>, <i8>
    %810 = andi %721, %cs22_0c {handshake.bb = 16 : ui32, handshake.name = "andi31"} : <i8>
    %cs30_6s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_6"} : <>
    %cs30_6c = constant %cs30_6s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_6", value = 1 : i32} : <>, <i32>
    %811 = addi %711#3, %cs30_6c {handshake.bb = 16 : ui32, handshake.name = "addi29"} : <i32>
    %812:4 = fork [4] %811 {handshake.bb = 16 : ui32, handshake.name = "fork125"} : <i32>
    %cs36_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs36_0"} : <>
    %cs36_0c = constant %cs36_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs36_0", value = 7 : i33} : <>, <i33>
    %814 = cmpi ugt, %805#3, %cs36_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi28"} : <i33>
    %815 = cmpi ult, %812#3, %750#0 {handshake.bb = 16 : ui32, handshake.name = "cmpi29"} : <i32>
    %816 = andi %814, %815 {handshake.bb = 16 : ui32, handshake.name = "andi32"} : <i1>
    %817:5 = fork [5] %816 {handshake.bb = 16 : ui32, handshake.name = "fork126"} : <i1>
    %cs29_2s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs29_2"} : <>
    %cs29_2c = constant %cs29_2s {handshake.bb = 16 : ui32, handshake.name = "constant_cs29_2", value = 1 : i64} : <>, <i64>
    %818 = shli %809#0, %cs29_2c {handshake.bb = 16 : ui32, handshake.name = "shli28"} : <i64>
    %819 = trunci %818 {handshake.bb = 16 : ui32, handshake.name = "trunci52"} : <i64> to <i8>
    %cs33_2s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs33_2"} : <>
    %cs33_2c = constant %cs33_2s {handshake.bb = 16 : ui32, handshake.name = "constant_cs33_2", value = 2 : i64} : <>, <i64>
    %820 = shli %809#1, %cs33_2c {handshake.bb = 16 : ui32, handshake.name = "shli29"} : <i64>
    %821 = trunci %820 {handshake.bb = 16 : ui32, handshake.name = "trunci53"} : <i64> to <i8>
    %822 = addi %819, %821 {handshake.bb = 16 : ui32, handshake.name = "addi44"} : <i8>
    %823 = addi %806, %822 {handshake.bb = 16 : ui32, handshake.name = "addi50"} : <i8>
    %cs37_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs37_0"} : <>
    %cs37_0c = constant %cs37_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs37_0", value = -53 : i8} : <>, <i8>
    %825 = addi %823, %cs37_0c {handshake.bb = 16 : ui32, handshake.name = "addi30"} : <i8>
    %826 = addi %807, %825 {handshake.bb = 16 : ui32, handshake.name = "addi31"} : <i8>
    %cs26_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs26_0"} : <>
    %cs26_0c = constant %cs26_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs26_0", value = true} : <>, <i1>
    %827 = andi %735, %cs26_0c {handshake.bb = 16 : ui32, handshake.name = "andi33"} : <i1>
    %cs38_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs38_0"} : <>
    %cs38_0c = constant %cs38_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs38_0", value = false} : <>, <i1>
    %829 = cmpi eq, %827, %cs38_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi30"} : <i1>
    %cs30_5s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_5"} : <>
    %cs30_5c = constant %cs30_5s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_5", value = 1 : i32} : <>, <i32>
    %830 = shrui %732#10, %cs30_5c {handshake.bb = 16 : ui32, handshake.name = "shrui8"} : <i32>
    %cs30_4s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_4"} : <>
    %cs30_4c = constant %cs30_4s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_4", value = 1 : i32} : <>, <i32>
    %831 = addi %720#7, %cs30_4c {handshake.bb = 16 : ui32, handshake.name = "addi32"} : <i32>
    %832 = select %829[%830, %831] {handshake.bb = 16 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %cs32_3s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs32_3"} : <>
    %cs32_3c = constant %cs32_3s {handshake.bb = 16 : ui32, handshake.name = "constant_cs32_3", value = 3 : i32} : <>, <i32>
    %833 = shli %812#2, %cs32_3c {handshake.bb = 16 : ui32, handshake.name = "shli20"} : <i32>
    %834 = ori %832, %833 {handshake.bb = 16 : ui32, handshake.name = "ori3"} : <i32>
    %835 = extui %834 {handshake.bb = 16 : ui32, handshake.name = "extui56"} : <i32> to <i33>
    %836 = addi %745#2, %732#9 {handshake.bb = 16 : ui32, handshake.name = "addi33"} : <i32>
    %cs31_5s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_5"} : <>
    %cs31_5c = constant %cs31_5s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_5", value = 24 : i32} : <>, <i32>
    %837 = shli %745#3, %cs31_5c {handshake.bb = 16 : ui32, handshake.name = "shli21"} : <i32>
    %cs31_4s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_4"} : <>
    %cs31_4c = constant %cs31_4s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_4", value = 24 : i32} : <>, <i32>
    %838 = shrsi %837, %cs31_4c {handshake.bb = 16 : ui32, handshake.name = "shrsi16"} : <i32>
    %839 = subi %812#1, %838 {handshake.bb = 16 : ui32, handshake.name = "subi6"} : <i32>
    %840 = xori %836, %839 {handshake.bb = 16 : ui32, handshake.name = "xori12"} : <i32>
    %841 = extui %840 {handshake.bb = 16 : ui32, handshake.name = "extui57"} : <i32> to <i33>
    %842 = subi %835, %841 {handshake.bb = 16 : ui32, handshake.name = "subi7"} : <i33>
    %843:5 = fork [5] %842 {handshake.bb = 16 : ui32, handshake.name = "fork127"} : <i33>
    %844 = trunci %843#0 {handshake.bb = 16 : ui32, handshake.name = "trunci54"} : <i33> to <i8>
    %845 = trunci %843#1 {handshake.bb = 16 : ui32, handshake.name = "trunci55"} : <i33> to <i8>
    %846 = extsi %843#4 {handshake.bb = 16 : ui32, handshake.name = "extsi6"} : <i33> to <i64>
    %847:2 = fork [2] %846 {handshake.bb = 16 : ui32, handshake.name = "fork128"} : <i64>
    %cs23_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs23_0"} : <>
    %cs23_0c = constant %cs23_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs23_0", value = -1 : i8} : <>, <i8>
    %848 = andi %723, %cs23_0c {handshake.bb = 16 : ui32, handshake.name = "andi34"} : <i8>
    %849 = addi %711#2, %776 {handshake.bb = 16 : ui32, handshake.name = "addi51"} : <i32>
    %850:4 = fork [4] %849 {handshake.bb = 16 : ui32, handshake.name = "fork129"} : <i32>
    %cs39_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs39_0"} : <>
    %cs39_0c = constant %cs39_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs39_0", value = 7 : i33} : <>, <i33>
    %852 = cmpi ugt, %843#3, %cs39_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi31"} : <i33>
    %853 = cmpi ult, %850#3, %750#1 {handshake.bb = 16 : ui32, handshake.name = "cmpi32"} : <i32>
    %854 = andi %852, %853 {handshake.bb = 16 : ui32, handshake.name = "andi35"} : <i1>
    %855 = select %817#4[%826, %788] {handshake.bb = 16 : ui32, handshake.name = "select16"} : <i1>, <i8>
    %856 = select %817#0[%843#2, %805#2] {handshake.bb = 16 : ui32, handshake.name = "select17"} : <i1>, <i33>
    %857 = select %817#1[%848, %810] {handshake.bb = 16 : ui32, handshake.name = "select18"} : <i1>, <i8>
    %858 = select %817#3[%850#2, %812#0] {handshake.bb = 16 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %859 = andi %817#2, %854 {handshake.bb = 16 : ui32, handshake.name = "andi44"} : <i1>
    %860:5 = fork [5] %859 {handshake.bb = 16 : ui32, handshake.name = "fork130"} : <i1>
    %cs29_1s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs29_1"} : <>
    %cs29_1c = constant %cs29_1s {handshake.bb = 16 : ui32, handshake.name = "constant_cs29_1", value = 1 : i64} : <>, <i64>
    %861 = shli %847#0, %cs29_1c {handshake.bb = 16 : ui32, handshake.name = "shli30"} : <i64>
    %862 = trunci %861 {handshake.bb = 16 : ui32, handshake.name = "trunci56"} : <i64> to <i8>
    %cs33_1s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs33_1"} : <>
    %cs33_1c = constant %cs33_1s {handshake.bb = 16 : ui32, handshake.name = "constant_cs33_1", value = 2 : i64} : <>, <i64>
    %863 = shli %847#1, %cs33_1c {handshake.bb = 16 : ui32, handshake.name = "shli31"} : <i64>
    %864 = trunci %863 {handshake.bb = 16 : ui32, handshake.name = "trunci57"} : <i64> to <i8>
    %865 = addi %862, %864 {handshake.bb = 16 : ui32, handshake.name = "addi52"} : <i8>
    %866 = addi %844, %865 {handshake.bb = 16 : ui32, handshake.name = "addi53"} : <i8>
    %cs40_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs40_0"} : <>
    %cs40_0c = constant %cs40_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs40_0", value = -53 : i8} : <>, <i8>
    %868 = addi %866, %cs40_0c {handshake.bb = 16 : ui32, handshake.name = "addi35"} : <i8>
    %869 = addi %845, %868 {handshake.bb = 16 : ui32, handshake.name = "addi36"} : <i8>
    %cs27_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs27_0"} : <>
    %cs27_0c = constant %cs27_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs27_0", value = true} : <>, <i1>
    %870 = andi %737, %cs27_0c {handshake.bb = 16 : ui32, handshake.name = "andi36"} : <i1>
    %cs41_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs41_0"} : <>
    %cs41_0c = constant %cs41_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs41_0", value = false} : <>, <i1>
    %872 = cmpi eq, %870, %cs41_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi33"} : <i1>
    %cs30_3s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_3"} : <>
    %cs30_3c = constant %cs30_3s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_3", value = 1 : i32} : <>, <i32>
    %873 = shrui %732#8, %cs30_3c {handshake.bb = 16 : ui32, handshake.name = "shrui9"} : <i32>
    %cs30_2s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_2"} : <>
    %cs30_2c = constant %cs30_2s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_2", value = 1 : i32} : <>, <i32>
    %874 = addi %720#6, %cs30_2c {handshake.bb = 16 : ui32, handshake.name = "addi37"} : <i32>
    %875 = select %872[%873, %874] {handshake.bb = 16 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %cs32_2s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs32_2"} : <>
    %cs32_2c = constant %cs32_2s {handshake.bb = 16 : ui32, handshake.name = "constant_cs32_2", value = 3 : i32} : <>, <i32>
    %876 = shli %850#1, %cs32_2c {handshake.bb = 16 : ui32, handshake.name = "shli22"} : <i32>
    %877 = ori %875, %876 {handshake.bb = 16 : ui32, handshake.name = "ori4"} : <i32>
    %878 = extui %877 {handshake.bb = 16 : ui32, handshake.name = "extui58"} : <i32> to <i33>
    %879 = addi %745#4, %732#7 {handshake.bb = 16 : ui32, handshake.name = "addi38"} : <i32>
    %cs31_3s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_3"} : <>
    %cs31_3c = constant %cs31_3s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_3", value = 24 : i32} : <>, <i32>
    %880 = shli %745#5, %cs31_3c {handshake.bb = 16 : ui32, handshake.name = "shli23"} : <i32>
    %cs31_2s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_2"} : <>
    %cs31_2c = constant %cs31_2s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_2", value = 24 : i32} : <>, <i32>
    %881 = shrsi %880, %cs31_2c {handshake.bb = 16 : ui32, handshake.name = "shrsi17"} : <i32>
    %882 = subi %850#0, %881 {handshake.bb = 16 : ui32, handshake.name = "subi8"} : <i32>
    %883 = xori %879, %882 {handshake.bb = 16 : ui32, handshake.name = "xori13"} : <i32>
    %884 = extui %883 {handshake.bb = 16 : ui32, handshake.name = "extui59"} : <i32> to <i33>
    %885 = subi %878, %884 {handshake.bb = 16 : ui32, handshake.name = "subi9"} : <i33>
    %886:5 = fork [5] %885 {handshake.bb = 16 : ui32, handshake.name = "fork131"} : <i33>
    %887 = trunci %886#0 {handshake.bb = 16 : ui32, handshake.name = "trunci58"} : <i33> to <i8>
    %888 = trunci %886#1 {handshake.bb = 16 : ui32, handshake.name = "trunci59"} : <i33> to <i8>
    %889 = extsi %886#4 {handshake.bb = 16 : ui32, handshake.name = "extsi7"} : <i33> to <i64>
    %890:2 = fork [2] %889 {handshake.bb = 16 : ui32, handshake.name = "fork132"} : <i64>
    %cs24_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs24_0"} : <>
    %cs24_0c = constant %cs24_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs24_0", value = -1 : i8} : <>, <i8>
    %891 = andi %725, %cs24_0c {handshake.bb = 16 : ui32, handshake.name = "andi37"} : <i8>
    %cs32_1s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs32_1"} : <>
    %cs32_1c = constant %cs32_1s {handshake.bb = 16 : ui32, handshake.name = "constant_cs32_1", value = 3 : i32} : <>, <i32>
    %892 = addi %711#1, %cs32_1c {handshake.bb = 16 : ui32, handshake.name = "addi54"} : <i32>
    %893:4 = fork [4] %892 {handshake.bb = 16 : ui32, handshake.name = "fork133"} : <i32>
    %cs42_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs42_0"} : <>
    %cs42_0c = constant %cs42_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs42_0", value = 7 : i33} : <>, <i33>
    %895 = cmpi ugt, %886#3, %cs42_0c {handshake.bb = 16 : ui32, handshake.name = "cmpi34"} : <i33>
    %896 = cmpi ult, %893#3, %750#2 {handshake.bb = 16 : ui32, handshake.name = "cmpi35"} : <i32>
    %897 = andi %895, %896 {handshake.bb = 16 : ui32, handshake.name = "andi38"} : <i1>
    %898 = select %860#4[%869, %855] {handshake.bb = 16 : ui32, handshake.name = "select22"} : <i1>, <i8>
    %899 = select %860#0[%886#2, %856] {handshake.bb = 16 : ui32, handshake.name = "select23"} : <i1>, <i33>
    %900 = select %860#1[%891, %857] {handshake.bb = 16 : ui32, handshake.name = "select24"} : <i1>, <i8>
    %901 = select %860#3[%893#2, %858] {handshake.bb = 16 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %902 = andi %860#2, %897 {handshake.bb = 16 : ui32, handshake.name = "andi45"} : <i1>
    %903:5 = fork [5] %902 {handshake.bb = 16 : ui32, handshake.name = "fork134"} : <i1>
    %cs29_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs29_0"} : <>
    %cs29_0c = constant %cs29_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs29_0", value = 1 : i64} : <>, <i64>
    %904 = shli %890#0, %cs29_0c {handshake.bb = 16 : ui32, handshake.name = "shli32"} : <i64>
    %905 = trunci %904 {handshake.bb = 16 : ui32, handshake.name = "trunci60"} : <i64> to <i8>
    %cs33_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs33_0"} : <>
    %cs33_0c = constant %cs33_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs33_0", value = 2 : i64} : <>, <i64>
    %906 = shli %890#1, %cs33_0c {handshake.bb = 16 : ui32, handshake.name = "shli33"} : <i64>
    %907 = trunci %906 {handshake.bb = 16 : ui32, handshake.name = "trunci61"} : <i64> to <i8>
    %908 = addi %905, %907 {handshake.bb = 16 : ui32, handshake.name = "addi55"} : <i8>
    %909 = addi %887, %908 {handshake.bb = 16 : ui32, handshake.name = "addi56"} : <i8>
    %910 = constant %752 {handshake.bb = 16 : ui32, handshake.name = "constant148", value = -53 : i8} : <>, <i8>
    %911 = addi %909, %910 {handshake.bb = 16 : ui32, handshake.name = "addi40"} : <i8>
    %912 = addi %888, %911 {handshake.bb = 16 : ui32, handshake.name = "addi41"} : <i8>
    %cs28_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs28_0"} : <>
    %cs28_0c = constant %cs28_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs28_0", value = true} : <>, <i1>
    %913 = andi %739, %cs28_0c {handshake.bb = 16 : ui32, handshake.name = "andi39"} : <i1>
    %914 = constant %770 {handshake.bb = 16 : ui32, handshake.name = "constant149", value = false} : <>, <i1>
    %915 = cmpi eq, %913, %914 {handshake.bb = 16 : ui32, handshake.name = "cmpi36"} : <i1>
    %cs30_1s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_1"} : <>
    %cs30_1c = constant %cs30_1s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_1", value = 1 : i32} : <>, <i32>
    %916 = shrui %732#6, %cs30_1c {handshake.bb = 16 : ui32, handshake.name = "shrui10"} : <i32>
    %cs30_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs30_0"} : <>
    %cs30_0c = constant %cs30_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs30_0", value = 1 : i32} : <>, <i32>
    %917 = addi %720#5, %cs30_0c {handshake.bb = 16 : ui32, handshake.name = "addi42"} : <i32>
    %918 = select %915[%916, %917] {handshake.bb = 16 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %cs32_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs32_0"} : <>
    %cs32_0c = constant %cs32_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs32_0", value = 3 : i32} : <>, <i32>
    %919 = shli %893#1, %cs32_0c {handshake.bb = 16 : ui32, handshake.name = "shli24"} : <i32>
    %920 = ori %918, %919 {handshake.bb = 16 : ui32, handshake.name = "ori5"} : <i32>
    %921 = extui %920 {handshake.bb = 16 : ui32, handshake.name = "extui60"} : <i32> to <i33>
    %922 = addi %745#6, %732#5 {handshake.bb = 16 : ui32, handshake.name = "addi43"} : <i32>
    %cs31_1s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_1"} : <>
    %cs31_1c = constant %cs31_1s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_1", value = 24 : i32} : <>, <i32>
    %923 = shli %745#7, %cs31_1c {handshake.bb = 16 : ui32, handshake.name = "shli25"} : <i32>
    %cs31_0s = source {handshake.bb = 16 : ui32, handshake.name = "source_cs31_0"} : <>
    %cs31_0c = constant %cs31_0s {handshake.bb = 16 : ui32, handshake.name = "constant_cs31_0", value = 24 : i32} : <>, <i32>
    %924 = shrsi %923, %cs31_0c {handshake.bb = 16 : ui32, handshake.name = "shrsi18"} : <i32>
    %925 = subi %893#0, %924 {handshake.bb = 16 : ui32, handshake.name = "subi10"} : <i32>
    %926 = xori %922, %925 {handshake.bb = 16 : ui32, handshake.name = "xori14"} : <i32>
    %927 = extui %926 {handshake.bb = 16 : ui32, handshake.name = "extui61"} : <i32> to <i33>
    %928 = subi %921, %927 {handshake.bb = 16 : ui32, handshake.name = "subi11"} : <i33>
    %929:2 = fork [2] %928 {handshake.bb = 16 : ui32, handshake.name = "fork135"} : <i33>
    %930 = andi %727, %728 {handshake.bb = 16 : ui32, handshake.name = "andi40"} : <i8>
    %931 = addi %711#0, %757 {handshake.bb = 16 : ui32, handshake.name = "addi57"} : <i32>
    %932:2 = fork [2] %931 {handshake.bb = 16 : ui32, handshake.name = "fork136"} : <i32>
    %933 = constant %754 {handshake.bb = 16 : ui32, handshake.name = "constant150", value = 7 : i33} : <>, <i33>
    %934 = cmpi ugt, %929#1, %933 {handshake.bb = 16 : ui32, handshake.name = "cmpi37"} : <i33>
    %935 = cmpi ult, %932#1, %750#3 {handshake.bb = 16 : ui32, handshake.name = "cmpi38"} : <i32>
    %936 = andi %934, %935 {handshake.bb = 16 : ui32, handshake.name = "andi41"} : <i1>
    %937 = select %903#4[%912, %898] {handshake.bb = 16 : ui32, handshake.name = "select28"} : <i1>, <i8>
    %938 = select %903#0[%929#0, %899] {handshake.bb = 16 : ui32, handshake.name = "select29"} : <i1>, <i33>
    %939 = select %903#1[%930, %900] {handshake.bb = 16 : ui32, handshake.name = "select30"} : <i1>, <i8>
    %940 = select %903#3[%932#0, %901] {handshake.bb = 16 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %941 = andi %903#2, %936 {handshake.bb = 16 : ui32, handshake.name = "andi46"} : <i1>
    %942:14 = fork [14] %941 {handshake.bb = 16 : ui32, handshake.name = "fork137"} : <i1>
    %trueResult_270, %falseResult_271 = cond_br %942#13, %940 {handshake.bb = 16 : ui32, handshake.name = "cond_br134"} : <i1>, <i32>
    sink %falseResult_271 {handshake.name = "sink34"} : <i32>
    %trueResult_272, %falseResult_273 = cond_br %942#3, %938 {handshake.bb = 16 : ui32, handshake.name = "cond_br135"} : <i1>, <i33>
    %943 = trunci %falseResult_273 {handshake.bb = 16 : ui32, handshake.name = "trunci62"} : <i33> to <i32>
    %trueResult_274, %falseResult_275 = cond_br %942#12, %718 {handshake.bb = 16 : ui32, handshake.name = "cond_br136"} : <i1>, <i32>
    %trueResult_276, %falseResult_277 = cond_br %942#11, %720#4 {handshake.bb = 16 : ui32, handshake.name = "cond_br137"} : <i1>, <i32>
    %trueResult_278, %falseResult_279 = cond_br %942#10, %729 {handshake.bb = 16 : ui32, handshake.name = "cond_br138"} : <i1>, <i32>
    %trueResult_280, %falseResult_281 = cond_br %942#9, %730 {handshake.bb = 16 : ui32, handshake.name = "cond_br139"} : <i1>, <i32>
    %trueResult_282, %falseResult_283 = cond_br %942#8, %732#4 {handshake.bb = 16 : ui32, handshake.name = "cond_br140"} : <i1>, <i32>
    %trueResult_284, %falseResult_285 = cond_br %942#1, %741 {handshake.bb = 16 : ui32, handshake.name = "cond_br141"} : <i1>, <i4>
    %trueResult_286, %falseResult_287 = cond_br %942#0, %743#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br142"} : <i1>, <i4>
    %trueResult_288, %falseResult_289 = cond_br %942#7, %746 {handshake.bb = 16 : ui32, handshake.name = "cond_br143"} : <i1>, <i32>
    %trueResult_290, %falseResult_291 = cond_br %942#2, %748#0 {handshake.bb = 16 : ui32, handshake.name = "cond_br144"} : <i1>, <i4>
    sink %falseResult_291 {handshake.name = "sink35"} : <i4>
    %trueResult_292, %falseResult_293 = cond_br %942#6, %result_268 {handshake.bb = 16 : ui32, handshake.name = "cond_br145"} : <i1>, <>
    %trueResult_294, %falseResult_295 = cond_br %942#4, %939 {handshake.bb = 16 : ui32, handshake.name = "cond_br146"} : <i1>, <i8>
    sink %trueResult_294 {handshake.name = "sink36"} : <i8>
    %944 = extui %falseResult_295 {handshake.bb = 16 : ui32, handshake.name = "extui62"} : <i8> to <i32>
    %trueResult_296, %falseResult_297 = cond_br %942#5, %937 {handshake.bb = 16 : ui32, handshake.name = "cond_br147"} : <i1>, <i8>
    sink %trueResult_296 {handshake.name = "sink37"} : <i8>
    %945 = mux %961#1 [%falseResult_243, %943] {handshake.bb = 17 : ui32, handshake.name = "mux101"} : <i1>, [<i32>, <i32>] to <i32>
    %946 = mux %961#3 [%falseResult_265, %944] {handshake.bb = 17 : ui32, handshake.name = "mux102"} : <i1>, [<i32>, <i32>] to <i32>
    %947 = mux %961#4 [%falseResult_267, %falseResult_297] {handshake.bb = 17 : ui32, handshake.name = "mux103"} : <i1>, [<i8>, <i8>] to <i8>
    %948 = mux %961#5 [%falseResult_245, %falseResult_275] {handshake.bb = 17 : ui32, handshake.name = "mux104"} : <i1>, [<i32>, <i32>] to <i32>
    %949 = mux %961#6 [%falseResult_247, %falseResult_277] {handshake.bb = 17 : ui32, handshake.name = "mux105"} : <i1>, [<i32>, <i32>] to <i32>
    %950 = mux %961#7 [%falseResult_249, %falseResult_279] {handshake.bb = 17 : ui32, handshake.name = "mux106"} : <i1>, [<i32>, <i32>] to <i32>
    %951 = mux %961#8 [%falseResult_251, %falseResult_281] {handshake.bb = 17 : ui32, handshake.name = "mux107"} : <i1>, [<i32>, <i32>] to <i32>
    %952 = mux %961#9 [%falseResult_253, %falseResult_283] {handshake.bb = 17 : ui32, handshake.name = "mux108"} : <i1>, [<i32>, <i32>] to <i32>
    %953 = mux %961#2 [%falseResult_255, %falseResult_285] {handshake.bb = 17 : ui32, handshake.name = "mux109"} : <i1>, [<i4>, <i4>] to <i4>
    %954:2 = fork [2] %953 {handshake.bb = 17 : ui32, handshake.name = "fork138"} : <i4>
    %955 = extui %954#0 {handshake.bb = 17 : ui32, handshake.name = "extui63"} : <i4> to <i5>
    %956 = mux %961#0 [%falseResult_257, %falseResult_287] {handshake.bb = 17 : ui32, handshake.name = "mux110"} : <i1>, [<i4>, <i4>] to <i4>
    %957 = extui %956 {handshake.bb = 17 : ui32, handshake.name = "extui64"} : <i4> to <i5>
    %959 = mux %961#10 [%falseResult_259, %falseResult_289] {handshake.bb = 17 : ui32, handshake.name = "mux111"} : <i1>, [<i32>, <i32>] to <i32>
    %960:2 = fork [2] %959 {handshake.bb = 17 : ui32, handshake.name = "fork139"} : <i32>
    %result_298, %index_299 = control_merge [%falseResult_263, %falseResult_293]  {handshake.bb = 17 : ui32, handshake.name = "control_merge16"} : [<>, <>] to <>, <i1>
    %961:11 = fork [11] %index_299 {handshake.bb = 17 : ui32, handshake.name = "fork140"} : <i1>
    %962 = source {handshake.bb = 17 : ui32, handshake.name = "source80"} : <>
    %964 = constant %962 {handshake.bb = 17 : ui32, handshake.name = "constant117", value = 1 : i32} : <>, <i32>
    %cs43_0s = source {handshake.bb = 17 : ui32, handshake.name = "source_cs43_0"} : <>
    %cs43_0c = constant %cs43_0s {handshake.bb = 17 : ui32, handshake.name = "constant_cs43_0", value = 1 : i5} : <>, <i5>
    %965 = addi %957, %cs43_0c {handshake.bb = 17 : ui32, handshake.name = "addi45"} : <i5>
    %966:2 = fork [2] %965 {handshake.bb = 17 : ui32, handshake.name = "fork142"} : <i5>
    %967 = trunci %966#0 {handshake.bb = 17 : ui32, handshake.name = "trunci63"} : <i5> to <i4>
    %968 = cmpi ne, %960#1, %964 {handshake.bb = 17 : ui32, handshake.name = "cmpi39"} : <i32>
    %969 = cmpi ult, %966#1, %955 {handshake.bb = 17 : ui32, handshake.name = "cmpi40"} : <i5>
    %970 = andi %968, %969 {handshake.bb = 17 : ui32, handshake.name = "andi42"} : <i1>
    %971:12 = fork [12] %970 {handshake.bb = 17 : ui32, handshake.name = "fork143"} : <i1>
    %trueResult_300, %falseResult_301 = cond_br %971#0, %967 {handshake.bb = 17 : ui32, handshake.name = "cond_br148"} : <i1>, <i4>
    sink %falseResult_301 {handshake.name = "sink38"} : <i4>
    %trueResult_302, %falseResult_303 = cond_br %971#11, %960#0 {handshake.bb = 17 : ui32, handshake.name = "cond_br149"} : <i1>, <i32>
    %trueResult_304, %falseResult_305 = cond_br %971#10, %947 {handshake.bb = 17 : ui32, handshake.name = "cond_br150"} : <i1>, <i8>
    %trueResult_306, %falseResult_307 = cond_br %971#9, %948 {handshake.bb = 17 : ui32, handshake.name = "cond_br151"} : <i1>, <i32>
    %trueResult_308, %falseResult_309 = cond_br %971#8, %949 {handshake.bb = 17 : ui32, handshake.name = "cond_br152"} : <i1>, <i32>
    %trueResult_310, %falseResult_311 = cond_br %971#7, %950 {handshake.bb = 17 : ui32, handshake.name = "cond_br153"} : <i1>, <i32>
    %trueResult_312, %falseResult_313 = cond_br %971#6, %951 {handshake.bb = 17 : ui32, handshake.name = "cond_br154"} : <i1>, <i32>
    %trueResult_314, %falseResult_315 = cond_br %971#5, %952 {handshake.bb = 17 : ui32, handshake.name = "cond_br155"} : <i1>, <i32>
    %trueResult_316, %falseResult_317 = cond_br %971#1, %954#1 {handshake.bb = 17 : ui32, handshake.name = "cond_br156"} : <i1>, <i4>
    sink %falseResult_317 {handshake.name = "sink39"} : <i4>
    %trueResult_318, %falseResult_319 = cond_br %971#4, %result_298 {handshake.bb = 17 : ui32, handshake.name = "cond_br157"} : <i1>, <>
    %trueResult_320, %falseResult_321 = cond_br %971#3, %945 {handshake.bb = 17 : ui32, handshake.name = "cond_br158"} : <i1>, <i32>
    sink %trueResult_320 {handshake.name = "sink40"} : <i32>
    %trueResult_322, %falseResult_323 = cond_br %971#2, %946 {handshake.bb = 17 : ui32, handshake.name = "cond_br159"} : <i1>, <i32>
    sink %trueResult_322 {handshake.name = "sink41"} : <i32>
    %972 = mux %983#0 [%falseResult_235, %falseResult_321] {handshake.bb = 18 : ui32, handshake.name = "mux112"} : <i1>, [<i32>, <i32>] to <i32>
    %973 = mux %983#1 [%falseResult_237, %falseResult_323] {handshake.bb = 18 : ui32, handshake.name = "mux113"} : <i1>, [<i32>, <i32>] to <i32>
    %974 = mux %983#2 [%falseResult_219, %falseResult_305] {handshake.bb = 18 : ui32, handshake.name = "mux114"} : <i1>, [<i8>, <i8>] to <i8>
    %975:2 = fork [2] %974 {handshake.bb = 18 : ui32, handshake.name = "fork144"} : <i8>
    %976 = mux %983#3 [%falseResult_217, %falseResult_303] {handshake.bb = 18 : ui32, handshake.name = "mux115"} : <i1>, [<i32>, <i32>] to <i32>
    %977 = mux %983#4 [%falseResult_221, %falseResult_307] {handshake.bb = 18 : ui32, handshake.name = "mux116"} : <i1>, [<i32>, <i32>] to <i32>
    %978 = mux %983#5 [%falseResult_223, %falseResult_309] {handshake.bb = 18 : ui32, handshake.name = "mux117"} : <i1>, [<i32>, <i32>] to <i32>
    %979 = mux %983#6 [%falseResult_225, %falseResult_311] {handshake.bb = 18 : ui32, handshake.name = "mux118"} : <i1>, [<i32>, <i32>] to <i32>
    %980 = mux %983#7 [%falseResult_227, %falseResult_313] {handshake.bb = 18 : ui32, handshake.name = "mux119"} : <i1>, [<i32>, <i32>] to <i32>
    %981:2 = fork [2] %980 {handshake.bb = 18 : ui32, handshake.name = "fork145"} : <i32>
    %982 = mux %983#8 [%falseResult_229, %falseResult_315] {handshake.bb = 18 : ui32, handshake.name = "mux120"} : <i1>, [<i32>, <i32>] to <i32>
    %result_324, %index_325 = control_merge [%falseResult_233, %falseResult_319]  {handshake.bb = 18 : ui32, handshake.name = "control_merge17"} : [<>, <>] to <>, <i1>
    %983:9 = fork [9] %index_325 {handshake.bb = 18 : ui32, handshake.name = "fork146"} : <i1>
    %984 = source {handshake.bb = 18 : ui32, handshake.name = "source81"} : <>
    %985 = constant %984 {handshake.bb = 18 : ui32, handshake.name = "constant118", value = 1 : i32} : <>, <i32>
    %986 = source {handshake.bb = 18 : ui32, handshake.name = "source82"} : <>
    %987 = constant %986 {handshake.bb = 18 : ui32, handshake.name = "constant119", value = 7 : i8} : <>, <i8>
    %988 = addi %982, %985 {handshake.bb = 18 : ui32, handshake.name = "addi46"} : <i32>
    %989:2 = fork [2] %988 {handshake.bb = 18 : ui32, handshake.name = "fork147"} : <i32>
    %990 = cmpi ugt, %975#1, %987 {handshake.bb = 18 : ui32, handshake.name = "cmpi41"} : <i8>
    %991 = cmpi slt, %989#1, %981#1 {handshake.bb = 18 : ui32, handshake.name = "cmpi42"} : <i32>
    %992 = andi %990, %991 {handshake.bb = 18 : ui32, handshake.name = "andi43"} : <i1>
    %993:10 = fork [10] %992 {handshake.bb = 18 : ui32, handshake.name = "fork148"} : <i1>
    %trueResult_326, %falseResult_327 = cond_br %993#9, %976 {handshake.bb = 18 : ui32, handshake.name = "cond_br160"} : <i1>, <i32>
    %trueResult_328, %falseResult_329 = cond_br %993#8, %975#0 {handshake.bb = 18 : ui32, handshake.name = "cond_br161"} : <i1>, <i8>
    %trueResult_330, %falseResult_331 = cond_br %993#7, %973 {handshake.bb = 18 : ui32, handshake.name = "cond_br162"} : <i1>, <i32>
    %trueResult_332, %falseResult_333 = cond_br %993#6, %972 {handshake.bb = 18 : ui32, handshake.name = "cond_br163"} : <i1>, <i32>
    %trueResult_334, %falseResult_335 = cond_br %993#5, %989#0 {handshake.bb = 18 : ui32, handshake.name = "cond_br164"} : <i1>, <i32>
    sink %falseResult_335 {handshake.name = "sink42"} : <i32>
    %trueResult_336, %falseResult_337 = cond_br %993#4, %977 {handshake.bb = 18 : ui32, handshake.name = "cond_br165"} : <i1>, <i32>
    sink %falseResult_337 {handshake.name = "sink43"} : <i32>
    %trueResult_338, %falseResult_339 = cond_br %993#3, %978 {handshake.bb = 18 : ui32, handshake.name = "cond_br166"} : <i1>, <i32>
    sink %falseResult_339 {handshake.name = "sink44"} : <i32>
    %trueResult_340, %falseResult_341 = cond_br %993#2, %979 {handshake.bb = 18 : ui32, handshake.name = "cond_br167"} : <i1>, <i32>
    sink %falseResult_341 {handshake.name = "sink45"} : <i32>
    %trueResult_342, %falseResult_343 = cond_br %993#1, %981#0 {handshake.bb = 18 : ui32, handshake.name = "cond_br168"} : <i1>, <i32>
    sink %falseResult_343 {handshake.name = "sink46"} : <i32>
    %trueResult_344, %falseResult_345 = cond_br %993#0, %result_324 {handshake.bb = 18 : ui32, handshake.name = "cond_br169"} : <i1>, <>
    %994 = mux %998#0 [%falseResult_5, %falseResult_333] {handshake.bb = 19 : ui32, handshake.name = "mux121"} : <i1>, [<i32>, <i32>] to <i32>
    %995 = mux %998#1 [%falseResult_3, %falseResult_331] {handshake.bb = 19 : ui32, handshake.name = "mux122"} : <i1>, [<i32>, <i32>] to <i32>
    %996 = mux %998#2 [%falseResult_1, %falseResult_329] {handshake.bb = 19 : ui32, handshake.name = "mux123"} : <i1>, [<i8>, <i8>] to <i8>
    %997 = mux %998#3 [%falseResult, %falseResult_327] {handshake.bb = 19 : ui32, handshake.name = "mux124"} : <i1>, [<i32>, <i32>] to <i32>
    %result_346, %index_347 = control_merge [%falseResult_17, %falseResult_345]  {handshake.bb = 19 : ui32, handshake.name = "control_merge18"} : [<>, <>] to <>, <i1>
    %998:4 = fork [4] %index_347 {handshake.bb = 19 : ui32, handshake.name = "fork149"} : <i1>
    sink %result_346 {handshake.name = "sink47"} : <>
    %999 = extui %996 {handshake.bb = 19 : ui32, handshake.name = "extui20"} : <i8> to <i32>
    %1000 = addi %997, %999 {handshake.bb = 19 : ui32, handshake.name = "addi47"} : <i32>
    %1001 = addi %1000, %995 {handshake.bb = 19 : ui32, handshake.name = "addi48"} : <i32>
    %1002 = addi %1001, %994 {handshake.bb = 19 : ui32, handshake.name = "addi49"} : <i32>
    end {handshake.bb = 19 : ui32, handshake.name = "end0"} %1002, %0#1 : <i32>, <>
  }
}

