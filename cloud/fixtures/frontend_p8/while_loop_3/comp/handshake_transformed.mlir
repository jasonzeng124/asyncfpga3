module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%89, %addressResult, %dataResult) %88#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %4 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %6 = mux %10#0 [%3, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %7:11 = fork [11] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %10#1 [%4, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9:9 = fork [9] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%5, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %14 = constant %13 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %27 = muli %7#9, %7#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %28 = cmpi slt, %27, %9#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %29:3 = fork [3] %28 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %30 = addi %7#8, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %32 = muli %31#2, %31#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %33 = cmpi slt, %32, %9#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %34 = addi %7#7, %14 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %36 = select %29#2[%31#1, %7#6] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %37 = select %29#1[%35#3, %31#0] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %38 = andi %29#0, %33 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39:3 = fork [3] %38 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %40 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %41 = cmpi slt, %40, %9#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %42 = addi %7#5, %16 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %44 = select %39#2[%35#0, %36] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %45 = select %39#1[%43#3, %37] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %46 = andi %39#0, %41 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %47:3 = fork [3] %46 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %48 = muli %43#1, %43#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %49 = cmpi slt, %48, %9#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %50 = addi %7#4, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %51:4 = fork [4] %50 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %52 = select %47#2[%43#0, %44] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %53 = select %47#1[%51#3, %45] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %54 = andi %47#0, %49 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %56 = muli %51#1, %51#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %57 = cmpi slt, %56, %9#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %58 = addi %7#3, %20 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %60 = select %55#2[%51#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %61 = select %55#1[%59#3, %53] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %62 = andi %55#0, %57 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %63:3 = fork [3] %62 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %64 = muli %59#1, %59#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %65 = cmpi slt, %64, %9#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %66 = addi %7#2, %22 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %67:4 = fork [4] %66 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %68 = select %63#2[%59#0, %60] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %69 = select %63#1[%67#3, %61] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %70 = andi %63#0, %65 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %71:3 = fork [3] %70 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %72 = muli %67#1, %67#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %73 = cmpi slt, %72, %9#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %74 = addi %7#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %75:4 = fork [4] %74 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %76 = select %71#2[%67#0, %68] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %77 = select %71#1[%75#3, %69] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %78 = andi %71#0, %73 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %79:3 = fork [3] %78 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %80 = muli %75#1, %75#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %81 = cmpi slt, %80, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %82 = addi %7#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %83 = select %79#2[%75#0, %76] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %84 = select %79#1[%82, %77] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %85 = andi %79#0, %81 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %86:4 = fork [4] %85 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %86#3, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %86#2, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %86#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %86#0, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %87 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %result_6, %index_7 = control_merge [%falseResult_3]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_7 {handshake.name = "sink3"} : <i1>
    %88:3 = fork [3] %result_6 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %89 = constant %88#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %90 = constant %88#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%90] %87 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

