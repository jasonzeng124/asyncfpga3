module {
  handshake.func @dot2(%arg0: memref<32xi32>, %arg1: memref<32xi32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "b", "n", "a_start", "b_start", "start"], resNames = ["out0", "a_end", "b_end", "end"]} {
    %0:4 = fork [4] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:3, %memEnd = mem_controller[%arg1 : memref<32xi32>] %arg4 (%addressResult_18, %addressResult_22, %addressResult_48) %91#1 {connectedBlocks = [3 : i32, 5 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i5>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:3, %memEnd_1 = mem_controller[%arg0 : memref<32xi32>] %arg3 (%addressResult, %addressResult_20, %addressResult_46) %91#0 {connectedBlocks = [3 : i32, 5 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i5>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %7 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 31 : i32} : <>, <i32>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %18 = addi %7, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19:2 = fork [2] %18 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %20 = cmpi ult, %19#1, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21 = select %20[%19#0, %15#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %22:2 = fork [2] %21 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %23 = addi %22#1, %12#1 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %25 = trunci %24#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %26 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %27 = andi %25, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = cmpi ult, %22#0, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %30 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %29#1, %30 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink3"} : <i1>
    %31:2 = fork [2] %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %32 = extui %31#0 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %33 = extui %31#1 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %34:2 = fork [2] %33 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %29#0, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %8#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %29#2, %24#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %35 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %36 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %38 = extui %37#1 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink5"} : <i1>
    %39:2 = fork [2] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <>
    %40 = subi %35, %38 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41 = constant %39#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %45 = br %37#0 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %46 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %47 = br %39#1 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <>
    %48 = mux %58#1 [%44#0, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %49:4 = fork [4] %48 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i5>
    %51 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 1 : i5} : <>, <i5>
    %52 = trunci %49#1 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i5>
    %53 = trunci %49#2 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i5>
    %54 = mux %58#2 [%44#1, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %58#0 [%45, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i1>, <i1>] to <i1>
    %56 = mux %58#3 [%46, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %result_16, %index_17 = control_merge [%47, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:4 = fork [4] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 2 : i32} : <>, <i32>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %addressResult, %dataResult = load[%53] %outputs_0#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_18, %dataResult_19 = load[%52] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i5>, <i32>, <i5>, <i32>
    %62 = muli %dataResult, %dataResult_19 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %63 = addi %54, %62 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %64 = addi %50, %51 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i5>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i5>
    %addressResult_20, %dataResult_21 = load[%65#1] %outputs_0#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_22, %dataResult_23 = load[%65#0] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i5>, <i32>, <i5>, <i32>
    %66 = muli %dataResult_21, %dataResult_23 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %67 = addi %63, %66 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %68 = addi %49#3, %60 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %70 = cmpi ne, %69#1, %57#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %71:5 = fork [5] %70 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %71#4, %69#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %72 = trunci %falseResult_25 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i5>
    %trueResult_26, %falseResult_27 = cond_br %71#3, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %73:2 = fork [2] %falseResult_27 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %71#0, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %71#2, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink6"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %71#1, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %74 = mux %78#2 [%34#0, %73#1] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = mux %78#0 [%32, %72] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %76 = mux %78#3 [%34#1, %73#0] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %78#1 [%trueResult_8, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i1>, <i1>] to <i1>
    %result_34, %index_35 = control_merge [%trueResult_10, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %78:4 = fork [4] %index_35 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %79 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %80 = constant %79 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = false} : <>, <i1>
    %81 = cmpi ne, %77, %80 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i1>
    %82:4 = fork [4] %81 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %82#0, %75 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink7"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %82#1, %76 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink8"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %82#2, %result_34 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %82#3, %74 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink9"} : <i32>
    %83 = merge %trueResult_36 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i5>
    %84:2 = fork [2] %83 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i5>
    %85 = merge %trueResult_38 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_45 {handshake.name = "sink10"} : <i1>
    %addressResult_46, %dataResult_47 = load[%84#1] %outputs_0#2 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_48, %dataResult_49 = load[%84#0] %outputs#2 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i5>, <i32>, <i5>, <i32>
    %86 = muli %dataResult_47, %dataResult_49 {handshake.bb = 5 : ui32, handshake.name = "muli2"} : <i32>
    %87 = addi %85, %86 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %88 = br %87 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %89 = br %result_44 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %90 = mux %index_51 [%6, %falseResult_43, %88] {handshake.bb = 6 : ui32, handshake.name = "mux8"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_50, %index_51 = control_merge [%falseResult_3, %falseResult_41, %89]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %91:2 = fork [2] %result_50 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %90, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

