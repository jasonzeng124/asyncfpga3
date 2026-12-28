module {
  handshake.func @binary_search(%arg0: !handshake.channel<i32>, %arg1: memref<101xi32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["search", "a", "a_start", "start"], resNames = ["out0", "a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg1 : memref<101xi32>] %arg2 (%addressResult, %addressResult_12) %result_26 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i7>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %6 = mux %12#0 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i7>, <i7>] to <i7>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i7>
    %8 = extui %7#2 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i7> to <i8>
    %9 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 2 : i8} : <>, <i8>
    %10 = mux %12#1 [%4, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:3 = fork [3] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%5, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %addressResult, %dataResult = load[%7#0] %outputs#0 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %15:2 = fork [2] %dataResult {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %16 = cmpi eq, %15#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %17 = addi %8, %9 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %18:2 = fork [2] %17 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i8>
    %19 = trunci %18#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i8> to <i7>
    %20 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 101 : i8} : <>, <i8>
    %21 = cmpi ult, %18#1, %20 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i8>
    %22 = cmpi ne, %15#1, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %23 = andi %22, %21 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %24:5 = fork [5] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult, %falseResult = cond_br %24#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i7>
    sink %falseResult {handshake.name = "sink0"} : <i7>
    %trueResult_0, %falseResult_1 = cond_br %24#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %24#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %24#1, %7#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i7>
    sink %trueResult_4 {handshake.name = "sink1"} : <i7>
    %trueResult_6, %falseResult_7 = cond_br %24#2, %16 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink2"} : <i1>
    %25 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %26 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i7>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i7> to <i32>
    %28 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %result_8, %index_9 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_9 {handshake.name = "sink3"} : <i1>
    %29:2 = fork [2] %result_8 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %32 = select %28[%31, %27] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %33 = constant %29#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %34 = br %33 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %35 = extui %34 {handshake.bb = 3 : ui32, handshake.name = "extui5"} : <i1> to <i7>
    %36 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %37 = br %32 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %38 = br %29#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %39 = mux %46#0 [%35, %trueResult_14] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i7>, <i7>] to <i7>
    %40:3 = fork [3] %39 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i7>
    %41 = extui %40#2 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i7> to <i8>
    %42 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i8} : <>, <i8>
    %43 = mux %46#1 [%36, %trueResult_16] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %44:3 = fork [3] %43 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %45 = mux %46#2 [%37, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%38, %trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %46:3 = fork [3] %index_11 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %addressResult_12, %dataResult_13 = load[%40#0] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i7>, <i32>, <i7>, <i32>
    %49:2 = fork [2] %dataResult_13 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %50 = cmpi eq, %49#0, %44#2 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %51 = addi %41, %42 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i8>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i8>
    %53 = trunci %52#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i8> to <i7>
    %54 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 101 : i8} : <>, <i8>
    %55 = cmpi ult, %52#1, %54 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i8>
    %56 = cmpi ne, %49#1, %44#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %57 = andi %56, %55 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i1>
    %58:6 = fork [6] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %trueResult_14, %falseResult_15 = cond_br %58#0, %53 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i7>
    sink %falseResult_15 {handshake.name = "sink4"} : <i7>
    %trueResult_16, %falseResult_17 = cond_br %58#5, %44#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %58#4, %45 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %58#3, %result_10 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_22, %falseResult_23 = cond_br %58#1, %40#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i7>
    sink %trueResult_22 {handshake.name = "sink6"} : <i7>
    %trueResult_24, %falseResult_25 = cond_br %58#2, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i1>
    sink %trueResult_24 {handshake.name = "sink7"} : <i1>
    %59 = merge %falseResult_19 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %60:2 = fork [2] %59 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i32>
    %61 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i7>
    %62 = extui %61 {handshake.bb = 4 : ui32, handshake.name = "extui7"} : <i7> to <i32>
    %63 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i1>
    %result_26, %index_27 = control_merge [%falseResult_21]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_27 {handshake.name = "sink8"} : <i1>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %66:2 = fork [2] %65 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %67 = select %63[%66#1, %62] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %68 = cmpi eq, %60#1, %66#0 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = select %68[%67, %60#0] {handshake.bb = 4 : ui32, handshake.name = "select5"} : <i1>, <i32>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %69, %memEnd, %0#1 : <i32>, <>, <>
  }
}

