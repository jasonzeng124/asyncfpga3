module {
  handshake.func @spmv(%arg0: !handshake.channel<i32>, %arg1: memref<11xi32>, %arg2: memref<10xi32>, %arg3: memref<10xi32>, %arg4: memref<10xi32>, %arg5: memref<10xi32>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, %arg9: !handshake.control<>, %arg10: !handshake.control<>, %arg11: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["n", "row", "col", "val", "vec", "out", "row_start", "col_start", "val_start", "vec_start", "out_start", "start"], resNames = ["out0", "row_end", "col_end", "val_end", "vec_end", "out_end", "end"]} {
    %0:4 = fork [4] %arg11 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %memEnd = mem_controller[%arg5 : memref<10xi32>] %arg10 (%139, %addressResult_101, %dataResult_102) %147#4 {connectedBlocks = [7 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i4>, !handshake.channel<i32>) -> ()
    %outputs:3, %memEnd_0 = mem_controller[%arg4 : memref<10xi32>] %arg9 (%addressResult_49, %addressResult_55, %addressResult_97) %147#3 {connectedBlocks = [4 : i32, 6 : i32], handshake.name = "mem_controller6"} :    (!handshake.channel<i4>, !handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:3, %memEnd_2 = mem_controller[%arg3 : memref<10xi32>] %arg8 (%addressResult_45, %addressResult_51, %addressResult_93) %147#2 {connectedBlocks = [4 : i32, 6 : i32], handshake.name = "mem_controller7"} :    (!handshake.channel<i4>, !handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_3:3, %memEnd_4 = mem_controller[%arg2 : memref<10xi32>] %arg7 (%addressResult_47, %addressResult_53, %addressResult_95) %147#1 {connectedBlocks = [4 : i32, 6 : i32], handshake.name = "mem_controller8"} :    (!handshake.channel<i4>, !handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_5:2, %memEnd_6 = mem_controller[%arg1 : memref<11xi32>] %arg6 (%addressResult, %addressResult_11) %147#0 {connectedBlocks = [1 : i32], handshake.name = "mem_controller9"} :    (!handshake.channel<i4>, !handshake.channel<i4>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_7, %falseResult_8 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_8 {handshake.name = "sink0"} : <i32>
    %trueResult_9, %falseResult_10 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %8 = mux %14#0 [%7, %trueResult_103] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i4>
    %11 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i4} : <>, <i4>
    %12 = trunci %9#1 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i4>
    %13 = mux %14#1 [%trueResult_7, %trueResult_105] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_9, %trueResult_107]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %addressResult, %dataResult = load[%12] %outputs_5#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i4>, <i32>, <i4>, <i32>
    %17:2 = fork [2] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %18 = addi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i4>
    %addressResult_11, %dataResult_12 = load[%18] %outputs_5#1 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i4>, <i32>, <i4>, <i32>
    %19:2 = fork [2] %dataResult_12 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %20 = cmpi slt, %17#0, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:6 = fork [6] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %21#5, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %21#4, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %21#3, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %21#2, %19#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_20 {handshake.name = "sink1"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %21#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %22 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %trueResult_23, %falseResult_24 = cond_br %21#0, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    sink %trueResult_23 {handshake.name = "sink2"} : <i1>
    %23 = extui %falseResult_24 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %24 = merge %trueResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %25 = merge %trueResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %26 = merge %trueResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %27:3 = fork [3] %26 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %28 = merge %trueResult_19 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %result_25, %index_26 = control_merge [%trueResult_21]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_26 {handshake.name = "sink3"} : <i1>
    %30:2 = fork [2] %result_25 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = -1 : i32} : <>, <i32>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %34:2 = fork [2] %33 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <>
    %35 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %36 = subi %29#1, %27#2 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %38 = trunci %37#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %39 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = true} : <>, <i1>
    %40 = addi %29#0, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = subi %40, %27#1 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %42 = andi %38, %39 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %43 = cmpi ult, %41, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:7 = fork [7] %43 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i1>
    %45 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = false} : <>, <i1>
    %trueResult_27, %falseResult_28 = cond_br %44#1, %45 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    sink %falseResult_28 {handshake.name = "sink4"} : <i1>
    %46 = extui %trueResult_27 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %47:2 = fork [2] %46 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %44#6, %27#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %48:2 = fork [2] %trueResult_29 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i32>
    %49 = trunci %48#0 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i32> to <i4>
    %trueResult_31, %falseResult_32 = cond_br %44#5, %24 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %44#4, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %44#0, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i1>
    %trueResult_37, %falseResult_38 = cond_br %44#3, %30#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %trueResult_39, %falseResult_40 = cond_br %44#2, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %trueResult_39 {handshake.name = "sink5"} : <i32>
    %50 = merge %falseResult_32 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %51 = merge %falseResult_34 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %52 = merge %falseResult_30 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %53 = merge %falseResult_40 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %54 = merge %falseResult_36 {handshake.bb = 3 : ui32, handshake.name = "merge8"} : <i1>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %56 = extui %55#1 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i1> to <i32>
    %result_41, %index_42 = control_merge [%falseResult_38]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_42 {handshake.name = "sink6"} : <i1>
    %57:2 = fork [2] %result_41 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %58 = subi %53, %56 {handshake.bb = 3 : ui32, handshake.name = "subi2"} : <i32>
    %59 = br %52 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %61 = constant %57#0 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = false} : <>, <i1>
    %62 = br %61 {handshake.bb = 3 : ui32, handshake.name = "br3"} : <i1>
    %63 = extui %62 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %65 = br %50 {handshake.bb = 3 : ui32, handshake.name = "br4"} : <i32>
    %66 = br %51 {handshake.bb = 3 : ui32, handshake.name = "br5"} : <i32>
    %67 = br %55#0 {handshake.bb = 3 : ui32, handshake.name = "br6"} : <i1>
    %68 = br %58 {handshake.bb = 3 : ui32, handshake.name = "br7"} : <i32>
    %69 = br %57#1 {handshake.bb = 3 : ui32, handshake.name = "br8"} : <>
    %70 = mux %84#1 [%60#1, %trueResult_57] {handshake.bb = 4 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %71:4 = fork [4] %70 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %72 = trunci %71#0 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i32> to <i4>
    %73 = constant %88 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i4} : <>, <i4>
    %74 = trunci %71#1 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i32> to <i4>
    %75 = trunci %71#2 {handshake.bb = 4 : ui32, handshake.name = "trunci6"} : <i32> to <i4>
    %76 = mux %84#2 [%64#0, %trueResult_59] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %84#3 [%64#1, %trueResult_61] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %84#4 [%65, %trueResult_63] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %84#5 [%66, %trueResult_65] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %80 = mux %84#6 [%60#0, %trueResult_67] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %81 = mux %84#0 [%67, %trueResult_69] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %82 = mux %84#7 [%68, %trueResult_71] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %83:2 = fork [2] %82 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %result_43, %index_44 = control_merge [%69, %trueResult_73]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %84:8 = fork [8] %index_44 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %85 = source {handshake.bb = 4 : ui32, handshake.name = "source3"} : <>
    %86 = constant %85 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %87:2 = fork [2] %86 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %88 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %addressResult_45, %dataResult_46 = load[%75] %outputs_1#0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i4>, <i32>, <i4>, <i32>
    %addressResult_47, %dataResult_48 = load[%74] %outputs_3#0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i4>, <i32>, <i4>, <i32>
    %89 = trunci %dataResult_48 {handshake.bb = 4 : ui32, handshake.name = "trunci7"} : <i32> to <i4>
    %addressResult_49, %dataResult_50 = load[%89] %outputs#0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i4>, <i32>, <i4>, <i32>
    %90 = muli %dataResult_46, %dataResult_50 {handshake.bb = 4 : ui32, handshake.name = "muli0"} : <i32>
    %91 = addi %76, %90 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %92 = addi %72, %73 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i4>
    %93:2 = fork [2] %92 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i4>
    %addressResult_51, %dataResult_52 = load[%93#1] %outputs_1#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i4>, <i32>, <i4>, <i32>
    %addressResult_53, %dataResult_54 = load[%93#0] %outputs_3#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i4>, <i32>, <i4>, <i32>
    %94 = trunci %dataResult_54 {handshake.bb = 4 : ui32, handshake.name = "trunci8"} : <i32> to <i4>
    %addressResult_55, %dataResult_56 = load[%94] %outputs#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load7"} : <i4>, <i32>, <i4>, <i32>
    %95 = muli %dataResult_52, %dataResult_56 {handshake.bb = 4 : ui32, handshake.name = "muli1"} : <i32>
    %96 = addi %91, %95 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %97 = addi %71#3, %87#1 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %98 = addi %77, %87#0 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i32>
    %99:2 = fork [2] %98 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i32>
    %100 = cmpi ne, %99#1, %83#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %101:9 = fork [9] %100 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_57, %falseResult_58 = cond_br %101#8, %97 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %102 = trunci %falseResult_58 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i32> to <i4>
    %trueResult_59, %falseResult_60 = cond_br %101#7, %96 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %103:2 = fork [2] %falseResult_60 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i32>
    %trueResult_61, %falseResult_62 = cond_br %101#6, %99#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_62 {handshake.name = "sink7"} : <i32>
    %trueResult_63, %falseResult_64 = cond_br %101#5, %78 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_65, %falseResult_66 = cond_br %101#4, %79 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_67, %falseResult_68 = cond_br %101#3, %80 {handshake.bb = 4 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_69, %falseResult_70 = cond_br %101#0, %81 {handshake.bb = 4 : ui32, handshake.name = "cond_br28"} : <i1>, <i1>
    %trueResult_71, %falseResult_72 = cond_br %101#2, %83#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_72 {handshake.name = "sink8"} : <i32>
    %trueResult_73, %falseResult_74 = cond_br %101#1, %result_43 {handshake.bb = 4 : ui32, handshake.name = "cond_br30"} : <i1>, <>
    %104 = mux %111#2 [%47#0, %103#1] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %111#0 [%49, %102] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i4>, <i4>] to <i4>
    %106 = mux %111#3 [%47#1, %103#0] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %107 = mux %111#4 [%trueResult_31, %falseResult_64] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %108 = mux %111#5 [%trueResult_33, %falseResult_66] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %109 = mux %111#6 [%48#1, %falseResult_68] {handshake.bb = 5 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %110 = mux %111#1 [%trueResult_35, %falseResult_70] {handshake.bb = 5 : ui32, handshake.name = "mux16"} : <i1>, [<i1>, <i1>] to <i1>
    %result_75, %index_76 = control_merge [%trueResult_37, %falseResult_74]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %111:7 = fork [7] %index_76 {handshake.bb = 5 : ui32, handshake.name = "fork29"} : <i1>
    %112 = source {handshake.bb = 5 : ui32, handshake.name = "source5"} : <>
    %113 = constant %112 {handshake.bb = 5 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %114 = cmpi ne, %110, %113 {handshake.bb = 5 : ui32, handshake.name = "cmpi4"} : <i1>
    %115:7 = fork [7] %114 {handshake.bb = 5 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_77, %falseResult_78 = cond_br %115#1, %107 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_79, %falseResult_80 = cond_br %115#2, %108 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_81, %falseResult_82 = cond_br %115#3, %109 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_83, %falseResult_84 = cond_br %115#0, %105 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <i4>
    sink %falseResult_84 {handshake.name = "sink9"} : <i4>
    %trueResult_85, %falseResult_86 = cond_br %115#4, %106 {handshake.bb = 5 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    sink %falseResult_86 {handshake.name = "sink10"} : <i32>
    %trueResult_87, %falseResult_88 = cond_br %115#5, %result_75 {handshake.bb = 5 : ui32, handshake.name = "cond_br36"} : <i1>, <>
    %trueResult_89, %falseResult_90 = cond_br %115#6, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    sink %trueResult_89 {handshake.name = "sink11"} : <i32>
    %116 = merge %trueResult_77 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %117 = merge %trueResult_79 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %118 = merge %trueResult_81 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %119 = merge %trueResult_83 {handshake.bb = 6 : ui32, handshake.name = "merge12"} : <i4>
    %120:2 = fork [2] %119 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i4>
    %121 = merge %trueResult_85 {handshake.bb = 6 : ui32, handshake.name = "merge13"} : <i32>
    %result_91, %index_92 = control_merge [%trueResult_87]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_92 {handshake.name = "sink12"} : <i1>
    %addressResult_93, %dataResult_94 = load[%120#1] %outputs_1#2 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i4>, <i32>, <i4>, <i32>
    %addressResult_95, %dataResult_96 = load[%120#0] %outputs_3#2 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load9"} : <i4>, <i32>, <i4>, <i32>
    %122 = trunci %dataResult_96 {handshake.bb = 6 : ui32, handshake.name = "trunci10"} : <i32> to <i4>
    %addressResult_97, %dataResult_98 = load[%122] %outputs#2 {handshake.bb = 6 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i4>, <i32>, <i4>, <i32>
    %123 = muli %dataResult_94, %dataResult_98 {handshake.bb = 6 : ui32, handshake.name = "muli2"} : <i32>
    %124 = addi %121, %123 {handshake.bb = 6 : ui32, handshake.name = "addi7"} : <i32>
    %125 = br %124 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %126 = br %116 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %127 = br %117 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <i32>
    %128 = br %118 {handshake.bb = 6 : ui32, handshake.name = "br12"} : <i32>
    %129 = br %result_91 {handshake.bb = 6 : ui32, handshake.name = "br13"} : <>
    %130 = mux %137#0 [%23, %falseResult_90, %125] {handshake.bb = 7 : ui32, handshake.name = "mux17"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %131 = mux %137#1 [%falseResult_14, %falseResult_78, %126] {handshake.bb = 7 : ui32, handshake.name = "mux18"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %132:2 = fork [2] %131 {handshake.bb = 7 : ui32, handshake.name = "fork32"} : <i32>
    %133 = mux %137#2 [%falseResult_16, %falseResult_80, %127] {handshake.bb = 7 : ui32, handshake.name = "mux19"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %134:2 = fork [2] %133 {handshake.bb = 7 : ui32, handshake.name = "fork33"} : <i32>
    %135 = trunci %134#0 {handshake.bb = 7 : ui32, handshake.name = "trunci11"} : <i32> to <i4>
    %136 = mux %137#3 [%falseResult_18, %falseResult_82, %128] {handshake.bb = 7 : ui32, handshake.name = "mux20"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_99, %index_100 = control_merge [%falseResult_22, %falseResult_88, %129]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    %137:4 = fork [4] %index_100 {handshake.bb = 7 : ui32, handshake.name = "fork34"} : <i2>
    %138:2 = fork [2] %result_99 {handshake.bb = 7 : ui32, handshake.name = "fork35"} : <>
    %139 = constant %138#0 {handshake.bb = 7 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %140 = source {handshake.bb = 7 : ui32, handshake.name = "source6"} : <>
    %141 = constant %140 {handshake.bb = 7 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %addressResult_101, %dataResult_102 = store[%135] %130 {handshake.bb = 7 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i4>, <i32>, <i4>, <i32>
    %142 = addi %134#1, %141 {handshake.bb = 7 : ui32, handshake.name = "addi8"} : <i32>
    %143:2 = fork [2] %142 {handshake.bb = 7 : ui32, handshake.name = "fork36"} : <i32>
    %144 = cmpi ne, %143#1, %132#1 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %145:4 = fork [4] %144 {handshake.bb = 7 : ui32, handshake.name = "fork37"} : <i1>
    %trueResult_103, %falseResult_104 = cond_br %145#3, %143#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    sink %falseResult_104 {handshake.name = "sink13"} : <i32>
    %trueResult_105, %falseResult_106 = cond_br %145#2, %132#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    sink %falseResult_106 {handshake.name = "sink14"} : <i32>
    %trueResult_107, %falseResult_108 = cond_br %145#1, %138#1 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <>
    %trueResult_109, %falseResult_110 = cond_br %145#0, %136 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %trueResult_109 {handshake.name = "sink15"} : <i32>
    %146 = mux %index_112 [%6, %falseResult_110] {handshake.bb = 8 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %result_111, %index_112 = control_merge [%falseResult_10, %falseResult_108]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    %147:5 = fork [5] %result_111 {handshake.bb = 8 : ui32, handshake.name = "fork38"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %146, %memEnd_6, %memEnd_4, %memEnd_2, %memEnd_0, %memEnd, %0#1 : <i32>, <>, <>, <>, <>, <>, <>
  }
}

