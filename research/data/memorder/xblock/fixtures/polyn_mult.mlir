module {
  handshake.func @polyn_mult(%arg0: memref<100xi32>, %arg1: memref<100xi32>, %arg2: memref<100xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "out", "a_start", "b_start", "out_start", "start"], resNames = ["out0", "a_end", "b_end", "out_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg2 : memref<100xi32>] %arg5 (%9, %addressResult, %dataResult, %31, %addressResult_16, %addressResult_18, %dataResult_19, %70, %addressResult_36, %addressResult_38, %dataResult_39) %98#2 {connectedBlocks = [1 : i32, 2 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<100xi32>] %arg4 (%addressResult_14, %addressResult_34) %98#1 {connectedBlocks = [2 : i32, 4 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg0 : memref<100xi32>] %arg3 (%addressResult_12, %addressResult_32) %98#0 {connectedBlocks = [2 : i32, 4 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i7>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %7 = extui %6#2 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i7> to <i8>
    %result, %index = control_merge [%4, %trueResult_52]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:5 = fork [5] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %9 = constant %8#2 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %11 = constant %8#4 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 0 : i32} : <>, <i32>
    %addressResult, %dataResult = store[%6#0] %11 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load7", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store8", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    %12 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 100 : i8} : <>, <i8>
    %13 = subi %12, %7 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i8>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i8>
    %15 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 1 : i8} : <>, <i8>
    %16 = cmpi ugt, %14#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %17:4 = fork [4] %16 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = constant %8#1 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %17#3, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %19 = extui %trueResult {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %17#0, %6#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i7>
    %trueResult_6, %falseResult_7 = cond_br %17#1, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_7 {handshake.name = "sink1"} : <i8>
    %trueResult_8, %falseResult_9 = cond_br %17#2, %8#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %20 = mux %29#2 [%19, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21:3 = fork [3] %20 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %22 = trunci %21#0 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i32> to <i7>
    %23 = trunci %21#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i7>
    %24 = mux %29#0 [%trueResult_4, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i7>, <i7>] to <i7>
    %25:4 = fork [4] %24 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %26 = mux %29#1 [%trueResult_6, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i8>
    %28 = extsi %27#1 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i8> to <i32>
    %result_10, %index_11 = control_merge [%trueResult_8, %trueResult_26]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %29:3 = fork [3] %index_11 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %30:2 = fork [2] %result_10 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %31 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %33 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35 = addi %25#0, %22 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult_12, %dataResult_13 = load[%35] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %36 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = -28 : i7} : <>, <i7>
    %37 = subi %36, %23 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i7>
    %addressResult_14, %dataResult_15 = load[%37] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %38 = muli %dataResult_13, %dataResult_15 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %addressResult_16, %dataResult_17 = load[%25#2] %outputs#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i7>, <i32>, <i7>, <i32>
    %39 = addi %dataResult_17, %38 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %addressResult_18, %dataResult_19 = store[%25#1] %39 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load7", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store8", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i7>, <i32>, <i7>, <i32>
    %40 = addi %21#2, %33 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %42 = cmpi ult, %41#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %43#3, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %43#0, %25#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i7>
    %trueResult_24, %falseResult_25 = cond_br %43#1, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    sink %falseResult_25 {handshake.name = "sink3"} : <i8>
    %trueResult_26, %falseResult_27 = cond_br %43#2, %30#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %44 = mux %index_29 [%falseResult_5, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i7>
    %46 = extui %45#1 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i7> to <i8>
    %47 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 1 : i8} : <>, <i8>
    %result_28, %index_29 = control_merge [%falseResult_9, %falseResult_27]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %48:2 = fork [2] %result_28 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %50 = addi %46, %47 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i8>
    %51 = constant %48#0 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = false} : <>, <i1>
    %52 = br %51 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <i1>
    %53 = extui %52 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i8>
    %54 = br %45#0 {handshake.bb = 3 : ui32, handshake.name = "br5"} : <i7>
    %55 = br %50 {handshake.bb = 3 : ui32, handshake.name = "br6"} : <i8>
    %56 = br %48#1 {handshake.bb = 3 : ui32, handshake.name = "br7"} : <>
    %57 = mux %68#0 [%53, %79] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i8>, <i8>] to <i8>
    %58:3 = fork [3] %57 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i8>
    %59 = extui %58#2 {handshake.bb = 4 : ui32, handshake.name = "extui12"} : <i8> to <i9>
    %60 = constant %71 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i9} : <>, <i9>
    %61 = trunci %58#0 {handshake.bb = 4 : ui32, handshake.name = "trunci2"} : <i8> to <i7>
    %62 = trunci %58#1 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i8> to <i7>
    %63 = mux %68#1 [%54, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i7>, <i7>] to <i7>
    %64:4 = fork [4] %63 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i7>
    %65 = mux %68#2 [%55, %trueResult_44] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i8>, <i8>] to <i8>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i8>
    %67 = extui %66#0 {handshake.bb = 4 : ui32, handshake.name = "extui13"} : <i8> to <i9>
    %result_30, %index_31 = control_merge [%56, %trueResult_46]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %68:3 = fork [3] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %69:2 = fork [2] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <>
    %70 = constant %69#0 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %71 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %72 = subi %64#0, %61 {handshake.bb = 4 : ui32, handshake.name = "subi2"} : <i7>
    %addressResult_32, %dataResult_33 = load[%72] %outputs_2#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i7>, <i32>, <i7>, <i32>
    %addressResult_34, %dataResult_35 = load[%62] %outputs_0#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i7>, <i32>, <i7>, <i32>
    %73 = muli %dataResult_33, %dataResult_35 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %addressResult_36, %dataResult_37 = load[%64#2] %outputs#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load7"} : <i7>, <i32>, <i7>, <i32>
    %74 = addi %dataResult_37, %73 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %addressResult_38, %dataResult_39 = store[%64#1] %74 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load7", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store8"} : <i7>, <i32>, <i7>, <i32>
    %75 = addi %59, %60 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i9>
    %76:2 = fork [2] %75 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i9>
    %77 = cmpi ult, %76#1, %67 {handshake.bb = 4 : ui32, handshake.name = "cmpi2"} : <i9>
    %78:4 = fork [4] %77 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %78#0, %76#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i9>
    %79 = trunci %trueResult_40 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i9> to <i8>
    %trueResult_42, %falseResult_43 = cond_br %78#3, %64#3 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i7>
    %trueResult_44, %falseResult_45 = cond_br %78#2, %66#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %falseResult_45 {handshake.name = "sink4"} : <i8>
    %trueResult_46, %falseResult_47 = cond_br %78#1, %69#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %80 = merge %falseResult_41 {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i9>
    %81 = extui %80 {handshake.bb = 5 : ui32, handshake.name = "extui14"} : <i9> to <i10>
    %82 = merge %falseResult_43 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i7>
    %83:2 = fork [2] %82 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i7>
    %84 = extui %83#0 {handshake.bb = 5 : ui32, handshake.name = "extui15"} : <i7> to <i10>
    %85 = extui %83#1 {handshake.bb = 5 : ui32, handshake.name = "extui16"} : <i7> to <i8>
    %86 = constant %87 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i8} : <>, <i8>
    %result_48, %index_49 = control_merge [%falseResult_47]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_49 {handshake.name = "sink5"} : <i1>
    %87 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %88 = source {handshake.bb = 5 : ui32, handshake.name = "source6"} : <>
    %89 = addi %81, %84 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i10>
    %90 = addi %85, %86 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i8>
    %91:2 = fork [2] %90 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i8>
    %92 = trunci %91#0 {handshake.bb = 5 : ui32, handshake.name = "trunci5"} : <i8> to <i7>
    %93 = constant %88 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 100 : i8} : <>, <i8>
    %94 = cmpi ult, %91#1, %93 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i8>
    %95:3 = fork [3] %94 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %95#1, %92 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i7>
    sink %falseResult_51 {handshake.name = "sink6"} : <i7>
    %trueResult_52, %falseResult_53 = cond_br %95#2, %result_48 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %95#0, %89 {handshake.bb = 5 : ui32, handshake.name = "cond_br18"} : <i1>, <i10>
    sink %trueResult_54 {handshake.name = "sink7"} : <i10>
    %96 = merge %falseResult_55 {handshake.bb = 6 : ui32, handshake.name = "merge2"} : <i10>
    %97 = extui %96 {handshake.bb = 6 : ui32, handshake.name = "extui17"} : <i10> to <i32>
    %result_56, %index_57 = control_merge [%falseResult_53]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_57 {handshake.name = "sink8"} : <i1>
    %98:3 = fork [3] %result_56 {handshake.bb = 6 : ui32, handshake.name = "fork24"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %97, %memEnd_3, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>, <>
  }
}

