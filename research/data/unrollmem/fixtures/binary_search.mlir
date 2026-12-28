module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:4, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_18, %addressResult_34, %addressResult_46) %result_70 {connectedBlocks = [1 : i32, 3 : i32, 6 : i32, 7 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %6 = mux %11#0 [%3, %42] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i7>
    %9 = mux %11#1 [%4, %43] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%5, %44]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %addressResult, %dataResult = load[%8] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %12 = cmpi eq, %dataResult, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %13:3 = fork [3] %12 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %trueResult, %falseResult = cond_br %13#2, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %13#1, %10#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %13#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %14 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %15 = merge %falseResult {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %result_4, %index_5 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_5 {handshake.name = "sink0"} : <i1>
    %17:2 = fork [2] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %18 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %19 = constant %18 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 101 : i32} : <>, <i32>
    %20 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %21 = constant %20 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %22 = addi %16#1, %21 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %24 = trunci %23#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i7>
    %25 = cmpi ult, %23#1, %19 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:5 = fork [5] %25 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %14 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %26#3, %16#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %26#0, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %falseResult_11 {handshake.name = "sink2"} : <i7>
    %trueResult_12, %falseResult_13 = cond_br %26#2, %17#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %27 = constant %17#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %26#1, %27 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    sink %trueResult_14 {handshake.name = "sink3"} : <i1>
    %28 = extsi %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %29 = merge %trueResult_6 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %31 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %32 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i7>
    %33:2 = fork [2] %32 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %result_16, %index_17 = control_merge [%trueResult_12]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_17 {handshake.name = "sink4"} : <i1>
    %addressResult_18, %dataResult_19 = load[%33#0] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %34 = cmpi eq, %dataResult_19, %30#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %35#0, %33#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i7>
    sink %falseResult_21 {handshake.name = "sink5"} : <i7>
    %36 = extui %trueResult_20 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i7> to <i32>
    %trueResult_22, %falseResult_23 = cond_br %35#3, %30#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %35#2, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %35#1, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink6"} : <i32>
    %37 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %38 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %result_28, %index_29 = control_merge [%falseResult_25]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink7"} : <i1>
    %39 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 4 : i32} : <>, <i32>
    %41 = addi %38, %40 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %42 = br %41 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %43 = br %37 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %44 = br %result_28 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <>
    %45 = mux %47#0 [%trueResult, %28, %36] {handshake.bb = 5 : ui32, handshake.name = "mux2"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %46 = mux %47#1 [%trueResult_0, %falseResult_7, %trueResult_22] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%trueResult_2, %falseResult_13, %trueResult_24]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>] to <>, <i2>
    %47:2 = fork [2] %index_31 {handshake.bb = 5 : ui32, handshake.name = "fork12"} : <i2>
    %48:2 = fork [2] %result_30 {handshake.bb = 5 : ui32, handshake.name = "fork13"} : <>
    %49 = constant %48#0 {handshake.bb = 5 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %50 = br %49 {handshake.bb = 5 : ui32, handshake.name = "br9"} : <i1>
    %51 = extui %50 {handshake.bb = 6 : ui32, handshake.name = "extui6"} : <i1> to <i7>
    %52 = br %46 {handshake.bb = 5 : ui32, handshake.name = "br10"} : <i32>
    %53 = br %45 {handshake.bb = 5 : ui32, handshake.name = "br11"} : <i32>
    %54 = br %48#1 {handshake.bb = 5 : ui32, handshake.name = "br12"} : <>
    %55 = mux %60#0 [%51, %trueResult_60] {handshake.bb = 6 : ui32, handshake.name = "mux4"} : <i1>, [<i7>, <i7>] to <i7>
    %56:2 = fork [2] %55 {handshake.bb = 6 : ui32, handshake.name = "fork14"} : <i7>
    %57 = mux %60#1 [%52, %trueResult_62] {handshake.bb = 6 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %58:2 = fork [2] %57 {handshake.bb = 6 : ui32, handshake.name = "fork15"} : <i32>
    %59 = mux %60#2 [%53, %trueResult_64] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%54, %trueResult_66]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %60:3 = fork [3] %index_33 {handshake.bb = 6 : ui32, handshake.name = "fork16"} : <i1>
    %addressResult_34, %dataResult_35 = load[%56#0] %outputs#2 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %61 = cmpi eq, %dataResult_35, %58#1 {handshake.bb = 6 : ui32, handshake.name = "cmpi3"} : <i32>
    %62:4 = fork [4] %61 {handshake.bb = 6 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %62#0, %56#1 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i7>
    %63 = extui %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "extui7"} : <i7> to <i9>
    %trueResult_38, %falseResult_39 = cond_br %62#3, %59 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %62#2, %result_32 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %62#1, %58#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink8"} : <i32>
    %64 = merge %falseResult_43 {handshake.bb = 7 : ui32, handshake.name = "merge7"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 7 : ui32, handshake.name = "fork18"} : <i32>
    %66 = merge %falseResult_39 {handshake.bb = 7 : ui32, handshake.name = "merge8"} : <i32>
    %67 = merge %falseResult_37 {handshake.bb = 7 : ui32, handshake.name = "merge9"} : <i7>
    %68:2 = fork [2] %67 {handshake.bb = 7 : ui32, handshake.name = "fork19"} : <i7>
    %69 = extui %68#1 {handshake.bb = 7 : ui32, handshake.name = "extui8"} : <i7> to <i8>
    %70 = constant %71 {handshake.bb = 7 : ui32, handshake.name = "constant4", value = 2 : i8} : <>, <i8>
    %result_44, %index_45 = control_merge [%falseResult_41]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink9"} : <i1>
    %71 = source {handshake.bb = 7 : ui32, handshake.name = "source3"} : <>
    %72 = addi %69, %70 {handshake.bb = 7 : ui32, handshake.name = "addi2"} : <i8>
    %73:2 = fork [2] %72 {handshake.bb = 7 : ui32, handshake.name = "fork20"} : <i8>
    %74 = trunci %73#0 {handshake.bb = 7 : ui32, handshake.name = "trunci2"} : <i8> to <i7>
    %addressResult_46, %dataResult_47 = load[%74] %outputs#3 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i7>, <i32>, <i7>, <i32>
    %75 = cmpi eq, %dataResult_47, %65#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi4"} : <i32>
    %76:5 = fork [5] %75 {handshake.bb = 7 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %76#1, %73#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br22"} : <i1>, <i8>
    sink %falseResult_49 {handshake.name = "sink10"} : <i8>
    %77 = extui %trueResult_48 {handshake.bb = 7 : ui32, handshake.name = "extui9"} : <i8> to <i9>
    %trueResult_50, %falseResult_51 = cond_br %76#4, %66 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %76#3, %result_44 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_54, %falseResult_55 = cond_br %76#2, %65#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_54 {handshake.name = "sink11"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %76#0, %68#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br26"} : <i1>, <i7>
    sink %trueResult_56 {handshake.name = "sink12"} : <i7>
    %78 = merge %falseResult_55 {handshake.bb = 8 : ui32, handshake.name = "merge10"} : <i32>
    %79 = merge %falseResult_51 {handshake.bb = 8 : ui32, handshake.name = "merge11"} : <i32>
    %80 = merge %falseResult_57 {handshake.bb = 8 : ui32, handshake.name = "merge12"} : <i7>
    %81 = extui %80 {handshake.bb = 8 : ui32, handshake.name = "extui10"} : <i7> to <i8>
    %82 = constant %84 {handshake.bb = 8 : ui32, handshake.name = "constant5", value = 4 : i8} : <>, <i8>
    %result_58, %index_59 = control_merge [%falseResult_53]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink13"} : <i1>
    %83:2 = fork [2] %result_58 {handshake.bb = 8 : ui32, handshake.name = "fork22"} : <>
    %84 = source {handshake.bb = 8 : ui32, handshake.name = "source4"} : <>
    %85 = source {handshake.bb = 8 : ui32, handshake.name = "source5"} : <>
    %86 = addi %81, %82 {handshake.bb = 8 : ui32, handshake.name = "addi3"} : <i8>
    %87:2 = fork [2] %86 {handshake.bb = 8 : ui32, handshake.name = "fork23"} : <i8>
    %88 = trunci %87#0 {handshake.bb = 8 : ui32, handshake.name = "trunci3"} : <i8> to <i7>
    %89 = constant %85 {handshake.bb = 8 : ui32, handshake.name = "constant16", value = 101 : i8} : <>, <i8>
    %90 = cmpi ult, %87#1, %89 {handshake.bb = 8 : ui32, handshake.name = "cmpi5"} : <i8>
    %91:5 = fork [5] %90 {handshake.bb = 8 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_60, %falseResult_61 = cond_br %91#0, %88 {handshake.bb = 8 : ui32, handshake.name = "cond_br27"} : <i1>, <i7>
    sink %falseResult_61 {handshake.name = "sink14"} : <i7>
    %trueResult_62, %falseResult_63 = cond_br %91#1, %78 {handshake.bb = 8 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_63 {handshake.name = "sink15"} : <i32>
    %trueResult_64, %falseResult_65 = cond_br %91#2, %79 {handshake.bb = 8 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %91#3, %83#1 {handshake.bb = 8 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %92 = constant %83#0 {handshake.bb = 8 : ui32, handshake.name = "constant17", value = true} : <>, <i1>
    %trueResult_68, %falseResult_69 = cond_br %91#4, %92 {handshake.bb = 8 : ui32, handshake.name = "cond_br31"} : <i1>, <i1>
    sink %trueResult_68 {handshake.name = "sink16"} : <i1>
    %93 = extsi %falseResult_69 {handshake.bb = 8 : ui32, handshake.name = "extsi1"} : <i1> to <i9>
    %94 = mux %98#0 [%63, %77, %93] {handshake.bb = 9 : ui32, handshake.name = "mux7"} : <i2>, [<i9>, <i9>, <i9>] to <i9>
    %95 = extsi %94 {handshake.bb = 9 : ui32, handshake.name = "extsi2"} : <i9> to <i32>
    %96 = mux %98#1 [%trueResult_38, %trueResult_50, %falseResult_65] {handshake.bb = 9 : ui32, handshake.name = "mux8"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %97:2 = fork [2] %96 {handshake.bb = 9 : ui32, handshake.name = "fork25"} : <i32>
    %result_70, %index_71 = control_merge [%trueResult_40, %trueResult_52, %falseResult_67]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>, <>, <>] to <>, <i2>
    %98:2 = fork [2] %index_71 {handshake.bb = 9 : ui32, handshake.name = "fork26"} : <i2>
    %99 = source {handshake.bb = 9 : ui32, handshake.name = "source6"} : <>
    %100 = constant %99 {handshake.bb = 9 : ui32, handshake.name = "constant15", value = -1 : i32} : <>, <i32>
    %101 = cmpi eq, %97#1, %100 {handshake.bb = 9 : ui32, handshake.name = "cmpi6"} : <i32>
    %102 = select %101[%95, %97#0] {handshake.bb = 9 : ui32, handshake.name = "select1"} : <i1>, <i32>
    end {handshake.bb = 9 : ui32, handshake.name = "end0"} %102, %memEnd, %0#1 : <i32>, <>, <>
  }
}

