module {
  handshake.func @kmp(%arg0: memref<4xi8>, %arg1: memref<1000xi8>, %arg2: memref<4xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["pattern", "input", "kmpNext", "pattern_start", "input_start", "kmpNext_start", "start"], resNames = ["out0", "pattern_end", "input_end", "kmpNext_end", "end"]} {
    %0:7 = fork [7] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:3, %memEnd = mem_controller[%arg2 : memref<4xi32>] %arg5 (%1, %addressResult, %dataResult, %addressResult_26, %47, %addressResult_40, %dataResult_41, %addressResult_80, %addressResult_106) %143#2 {connectedBlocks = [0 : i32, 3 : i32, 4 : i32, 7 : i32, 9 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i32>, !handshake.channel<i2>, !handshake.channel<i2>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg1 : memref<1000xi8>] %arg4 (%addressResult_52) %143#1 {connectedBlocks = [5 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i8>
    %outputs_2:5, %memEnd_3 = mem_controller[%arg0 : memref<4xi8>] %arg3 (%addressResult_4, %addressResult_14, %addressResult_38, %addressResult_66, %addressResult_94) %143#0 {connectedBlocks = [1 : i32, 2 : i32, 4 : i32, 6 : i32, 8 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i2>, !handshake.channel<i2>) -> (!handshake.channel<i8>, !handshake.channel<i8>, !handshake.channel<i8>, !handshake.channel<i8>, !handshake.channel<i8>)
    %2 = constant %0#6 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant20", value = 0 : i2} : <>, <i2>
    %addressResult, %dataResult = store[%3] %2 {handshake.bb = 0 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load10", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i2>, <i32>, <i2>, <i32>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant21", value = false} : <>, <i1>
    %5 = br %4 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %6 = extui %5 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %7 = constant %0#2 {handshake.bb = 0 : ui32, handshake.name = "constant22", value = true} : <>, <i1>
    %8 = br %7 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %9 = extui %8 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i2>
    %10 = br %0#5 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %11 = mux %15#1 [%6, %trueResult_42] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %13 = mux %15#0 [%9, %trueResult_44] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i2>, <i2>] to <i2>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i2>
    %result, %index = control_merge [%10, %trueResult_46]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %addressResult_4, %dataResult_5 = load[%14#0] %outputs_2#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i2>, <i8>, <i2>, <i8>
    %18 = cmpi sgt, %12#1, %17 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %19#3, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %19#0, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i2>
    %trueResult_8, %falseResult_9 = cond_br %19#2, %dataResult_5 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i8>
    %trueResult_10, %falseResult_11 = cond_br %19#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %20 = mux %26#1 [%trueResult, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %22 = trunci %21#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i2>
    %23 = mux %26#0 [%trueResult_6, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %24 = mux %26#2 [%trueResult_8, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i8>, <i8>] to <i8>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i8>
    %result_12, %index_13 = control_merge [%trueResult_10, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26:3 = fork [3] %index_13 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %addressResult_14, %dataResult_15 = load[%22] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i2>, <i8>, <i2>, <i8>
    %27 = cmpi eq, %dataResult_15, %25#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i8>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %28#3, %21#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink0"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %28#0, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i2>
    %trueResult_20, %falseResult_21 = cond_br %28#2, %25#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i8>
    %trueResult_22, %falseResult_23 = cond_br %28#1, %result_12 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %29 = merge %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i2>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i2>
    %31 = merge %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i8>
    %result_24, %index_25 = control_merge [%falseResult_23]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_25 {handshake.name = "sink1"} : <i1>
    %32 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %33 = constant %32 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %addressResult_26, %dataResult_27 = load[%30#0] %outputs#0 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store5", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i2>, <i32>, <i2>, <i32>
    %34:2 = fork [2] %dataResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %35 = cmpi sgt, %34#0, %33 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %36:4 = fork [4] %35 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_28, %falseResult_29 = cond_br %36#3, %34#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %36#0, %30#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_32, %falseResult_33 = cond_br %36#2, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i8>
    %trueResult_34, %falseResult_35 = cond_br %36#1, %result_24 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %37 = mux %45#1 [%falseResult, %trueResult_16, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %38:3 = fork [3] %37 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 4 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %40 = mux %45#0 [%falseResult_7, %trueResult_18, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i2>, [<i2>, <i2>, <i2>] to <i2>
    %41:2 = fork [2] %40 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i2>
    %42 = extui %41#1 {handshake.bb = 4 : ui32, handshake.name = "extui6"} : <i2> to <i3>
    %43 = constant %50#0 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i3} : <>, <i3>
    %44 = mux %45#2 [%falseResult_9, %trueResult_20, %falseResult_33] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i2>, [<i8>, <i8>, <i8>] to <i8>
    %result_36, %index_37 = control_merge [%falseResult_11, %trueResult_22, %falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>, <>] to <>, <i2>
    %45:3 = fork [3] %index_37 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i2>
    %46:3 = fork [3] %result_36 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <>
    %47 = constant %46#1 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %48 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %49 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %50:2 = fork [2] %49 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <>
    %51 = constant %50#1 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %addressResult_38, %dataResult_39 = load[%39] %outputs_2#2 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i2>, <i8>, <i2>, <i8>
    %52 = cmpi eq, %dataResult_39, %44 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i8>
    %53 = addi %38#2, %51 {handshake.bb = 4 : ui32, handshake.name = "addi0"} : <i32>
    %54 = select %52[%53, %38#1] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %55:2 = fork [2] %54 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i32>
    %addressResult_40, %dataResult_41 = store[%41#0] %55#0 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load8", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load10", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i2>, <i32>, <i2>, <i32>
    %56 = addi %42, %43 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i3>
    %57:2 = fork [2] %56 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i3>
    %58 = trunci %57#0 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i3> to <i2>
    %59 = constant %48 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = -4 : i3} : <>, <i3>
    %60 = cmpi ult, %57#1, %59 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i3>
    %61:4 = fork [4] %60 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %61#1, %55#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink2"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %61#0, %58 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i2>
    sink %falseResult_45 {handshake.name = "sink3"} : <i2>
    %trueResult_46, %falseResult_47 = cond_br %61#2, %46#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %62 = constant %46#0 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = false} : <>, <i1>
    %trueResult_48, %falseResult_49 = cond_br %61#3, %62 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i1>
    %63:2 = fork [2] %falseResult_49 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i1>
    sink %trueResult_48 {handshake.name = "sink4"} : <i1>
    %64 = extui %63#1 {handshake.bb = 4 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %65:2 = fork [2] %64 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %66 = extui %63#0 {handshake.bb = 5 : ui32, handshake.name = "extui8"} : <i1> to <i10>
    %67 = mux %72#1 [%65#0, %trueResult_110] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %68 = mux %72#2 [%65#1, %trueResult_112] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %69:2 = fork [2] %68 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i32>
    %70 = mux %72#0 [%66, %trueResult_114] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i10>, <i10>] to <i10>
    %71:2 = fork [2] %70 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i10>
    %result_50, %index_51 = control_merge [%falseResult_47, %trueResult_116]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %72:3 = fork [3] %index_51 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %73 = source {handshake.bb = 5 : ui32, handshake.name = "source4"} : <>
    %74 = constant %73 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 0 : i32} : <>, <i32>
    %addressResult_52, %dataResult_53 = load[%71#0] %outputs_0 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i8>, <i10>, <i8>
    %75 = cmpi sgt, %69#1, %74 {handshake.bb = 5 : ui32, handshake.name = "cmpi5"} : <i32>
    %76:5 = fork [5] %75 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %76#4, %69#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %76#3, %67 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %76#0, %71#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i10>
    %trueResult_60, %falseResult_61 = cond_br %76#2, %dataResult_53 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i8>
    %trueResult_62, %falseResult_63 = cond_br %76#1, %result_50 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <>
    %77 = mux %84#1 [%trueResult_54, %trueResult_82] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %78:2 = fork [2] %77 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %79 = trunci %78#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %80 = mux %84#2 [%trueResult_56, %trueResult_84] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = mux %84#0 [%trueResult_58, %trueResult_86] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i10>, <i10>] to <i10>
    %82 = mux %84#3 [%trueResult_60, %trueResult_88] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i8>, <i8>] to <i8>
    %83:2 = fork [2] %82 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i8>
    %result_64, %index_65 = control_merge [%trueResult_62, %trueResult_90]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %84:4 = fork [4] %index_65 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %addressResult_66, %dataResult_67 = load[%79] %outputs_2#3 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load7"} : <i2>, <i8>, <i2>, <i8>
    %85 = cmpi eq, %dataResult_67, %83#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi6"} : <i8>
    %86:5 = fork [5] %85 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_68, %falseResult_69 = cond_br %86#4, %78#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %87 = trunci %falseResult_69 {handshake.bb = 6 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %trueResult_70, %falseResult_71 = cond_br %86#3, %80 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %86#0, %81 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i10>
    %trueResult_74, %falseResult_75 = cond_br %86#2, %83#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <i8>
    %trueResult_76, %falseResult_77 = cond_br %86#1, %result_64 {handshake.bb = 6 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %88 = merge %falseResult_71 {handshake.bb = 7 : ui32, handshake.name = "merge2"} : <i32>
    %89 = merge %falseResult_73 {handshake.bb = 7 : ui32, handshake.name = "merge3"} : <i10>
    %90 = merge %falseResult_75 {handshake.bb = 7 : ui32, handshake.name = "merge4"} : <i8>
    %91 = merge %87 {handshake.bb = 7 : ui32, handshake.name = "merge5"} : <i2>
    %result_78, %index_79 = control_merge [%falseResult_77]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_79 {handshake.name = "sink5"} : <i1>
    %92 = source {handshake.bb = 7 : ui32, handshake.name = "source5"} : <>
    %93 = constant %92 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %addressResult_80, %dataResult_81 = load[%91] %outputs#1 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i2>, <i32>, <i2>, <i32>
    %94:2 = fork [2] %dataResult_81 {handshake.bb = 7 : ui32, handshake.name = "fork30"} : <i32>
    %95 = cmpi sgt, %94#0, %93 {handshake.bb = 7 : ui32, handshake.name = "cmpi7"} : <i32>
    %96:5 = fork [5] %95 {handshake.bb = 7 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %96#4, %94#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %96#3, %88 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %96#0, %89 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i10>
    %trueResult_88, %falseResult_89 = cond_br %96#2, %90 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i8>
    %trueResult_90, %falseResult_91 = cond_br %96#1, %result_78 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %97 = mux %103#1 [%falseResult_55, %trueResult_68, %falseResult_83] {handshake.bb = 8 : ui32, handshake.name = "mux15"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %98:3 = fork [3] %97 {handshake.bb = 8 : ui32, handshake.name = "fork32"} : <i32>
    %99 = trunci %98#0 {handshake.bb = 8 : ui32, handshake.name = "trunci5"} : <i32> to <i2>
    %100 = mux %103#2 [%falseResult_57, %trueResult_70, %falseResult_85] {handshake.bb = 8 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %101 = mux %103#0 [%falseResult_59, %trueResult_72, %falseResult_87] {handshake.bb = 8 : ui32, handshake.name = "mux17"} : <i2>, [<i10>, <i10>, <i10>] to <i10>
    %102 = mux %103#3 [%falseResult_61, %trueResult_74, %falseResult_89] {handshake.bb = 8 : ui32, handshake.name = "mux18"} : <i2>, [<i8>, <i8>, <i8>] to <i8>
    %result_92, %index_93 = control_merge [%falseResult_63, %trueResult_76, %falseResult_91]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>, <>] to <>, <i2>
    %103:4 = fork [4] %index_93 {handshake.bb = 8 : ui32, handshake.name = "fork33"} : <i2>
    %104 = source {handshake.bb = 8 : ui32, handshake.name = "source6"} : <>
    %105 = constant %104 {handshake.bb = 8 : ui32, handshake.name = "constant14", value = 3 : i32} : <>, <i32>
    %106 = source {handshake.bb = 8 : ui32, handshake.name = "source7"} : <>
    %107 = constant %106 {handshake.bb = 8 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %addressResult_94, %dataResult_95 = load[%99] %outputs_2#4 {handshake.bb = 8 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load9"} : <i2>, <i8>, <i2>, <i8>
    %108 = cmpi eq, %dataResult_95, %102 {handshake.bb = 8 : ui32, handshake.name = "cmpi8"} : <i8>
    %109 = addi %98#2, %107 {handshake.bb = 8 : ui32, handshake.name = "addi2"} : <i32>
    %110 = select %108[%109, %98#1] {handshake.bb = 8 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %111:2 = fork [2] %110 {handshake.bb = 8 : ui32, handshake.name = "fork34"} : <i32>
    %112 = cmpi sgt, %111#1, %105 {handshake.bb = 8 : ui32, handshake.name = "cmpi9"} : <i32>
    %113:4 = fork [4] %112 {handshake.bb = 8 : ui32, handshake.name = "fork35"} : <i1>
    %trueResult_96, %falseResult_97 = cond_br %113#3, %100 {handshake.bb = 8 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_98, %falseResult_99 = cond_br %113#0, %101 {handshake.bb = 8 : ui32, handshake.name = "cond_br41"} : <i1>, <i10>
    %trueResult_100, %falseResult_101 = cond_br %113#2, %111#0 {handshake.bb = 8 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %114 = trunci %trueResult_100 {handshake.bb = 8 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %trueResult_102, %falseResult_103 = cond_br %113#1, %result_92 {handshake.bb = 8 : ui32, handshake.name = "cond_br43"} : <i1>, <>
    %115 = merge %trueResult_96 {handshake.bb = 9 : ui32, handshake.name = "merge6"} : <i32>
    %116 = merge %trueResult_98 {handshake.bb = 9 : ui32, handshake.name = "merge7"} : <i10>
    %117 = merge %114 {handshake.bb = 9 : ui32, handshake.name = "merge8"} : <i2>
    %118 = constant %119 {handshake.bb = 9 : ui32, handshake.name = "constant26", value = -1 : i2} : <>, <i2>
    %result_104, %index_105 = control_merge [%trueResult_102]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_105 {handshake.name = "sink6"} : <i1>
    %119 = source {handshake.bb = 9 : ui32, handshake.name = "source8"} : <>
    %120 = source {handshake.bb = 9 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 9 : ui32, handshake.name = "constant17", value = 1 : i32} : <>, <i32>
    %122 = addi %115, %121 {handshake.bb = 9 : ui32, handshake.name = "addi3"} : <i32>
    %123 = addi %117, %118 {handshake.bb = 9 : ui32, handshake.name = "addi4"} : <i2>
    %addressResult_106, %dataResult_107 = load[%123] %outputs#2 {handshake.bb = 9 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i2>, <i32>, <i2>, <i32>
    %124 = br %dataResult_107 {handshake.bb = 9 : ui32, handshake.name = "br5"} : <i32>
    %125 = br %122 {handshake.bb = 9 : ui32, handshake.name = "br6"} : <i32>
    %126 = br %116 {handshake.bb = 9 : ui32, handshake.name = "br7"} : <i10>
    %127 = br %result_104 {handshake.bb = 9 : ui32, handshake.name = "br8"} : <>
    %128 = mux %133#1 [%falseResult_101, %124] {handshake.bb = 10 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %133#2 [%falseResult_97, %125] {handshake.bb = 10 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %133#0 [%falseResult_99, %126] {handshake.bb = 10 : ui32, handshake.name = "mux21"} : <i1>, [<i10>, <i10>] to <i10>
    %131 = extui %130 {handshake.bb = 10 : ui32, handshake.name = "extui9"} : <i10> to <i11>
    %132 = constant %135 {handshake.bb = 10 : ui32, handshake.name = "constant27", value = 1 : i11} : <>, <i11>
    %result_108, %index_109 = control_merge [%falseResult_103, %127]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %133:3 = fork [3] %index_109 {handshake.bb = 10 : ui32, handshake.name = "fork36"} : <i1>
    %134 = source {handshake.bb = 10 : ui32, handshake.name = "source10"} : <>
    %135 = source {handshake.bb = 10 : ui32, handshake.name = "source11"} : <>
    %136 = addi %131, %132 {handshake.bb = 10 : ui32, handshake.name = "addi5"} : <i11>
    %137:2 = fork [2] %136 {handshake.bb = 10 : ui32, handshake.name = "fork37"} : <i11>
    %138 = trunci %137#0 {handshake.bb = 10 : ui32, handshake.name = "trunci7"} : <i11> to <i10>
    %139 = constant %134 {handshake.bb = 10 : ui32, handshake.name = "constant28", value = 1000 : i11} : <>, <i11>
    %140 = cmpi ult, %137#1, %139 {handshake.bb = 10 : ui32, handshake.name = "cmpi10"} : <i11>
    %141:4 = fork [4] %140 {handshake.bb = 10 : ui32, handshake.name = "fork38"} : <i1>
    %trueResult_110, %falseResult_111 = cond_br %141#1, %129 {handshake.bb = 10 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_112, %falseResult_113 = cond_br %141#2, %128 {handshake.bb = 10 : ui32, handshake.name = "cond_br45"} : <i1>, <i32>
    sink %falseResult_113 {handshake.name = "sink7"} : <i32>
    %trueResult_114, %falseResult_115 = cond_br %141#0, %138 {handshake.bb = 10 : ui32, handshake.name = "cond_br46"} : <i1>, <i10>
    sink %falseResult_115 {handshake.name = "sink8"} : <i10>
    %trueResult_116, %falseResult_117 = cond_br %141#3, %result_108 {handshake.bb = 10 : ui32, handshake.name = "cond_br47"} : <i1>, <>
    %142 = merge %falseResult_111 {handshake.bb = 11 : ui32, handshake.name = "merge9"} : <i32>
    %result_118, %index_119 = control_merge [%falseResult_117]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>] to <>, <i1>
    sink %index_119 {handshake.name = "sink9"} : <i1>
    %143:3 = fork [3] %result_118 {handshake.bb = 11 : ui32, handshake.name = "fork39"} : <>
    end {handshake.bb = 11 : ui32, handshake.name = "end0"} %142, %memEnd_3, %memEnd_1, %memEnd, %0#4 : <i32>, <>, <>, <>, <>
  }
}

