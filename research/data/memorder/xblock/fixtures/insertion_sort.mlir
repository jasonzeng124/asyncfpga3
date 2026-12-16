module {
  handshake.func @insertion_sort(%arg0: memref<30xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["A", "n", "A_start", "start"], resNames = ["A_end", "end"]} {
    %0:4 = fork [4] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:3, %memEnd = mem_controller[%arg0 : memref<30xi32>] %arg2 (%addressResult, %addressResult_6, %40, %addressResult_20, %addressResult_22, %dataResult_23, %59, %addressResult_38, %dataResult_39) %result_46 {connectedBlocks = [1 : i32, 2 : i32, 3 : i32, 4 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>)
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %6 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %7 = mux %11#0 [%6, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i5>
    %10 = mux %11#1 [%trueResult_0, %trueResult_42] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_44]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %addressResult, %dataResult = load[%9] %outputs#0 {handshake.bb = 1 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %12 = br %8#1 {handshake.bb = 1 : ui32, handshake.name = "br1"} : <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %14 = br %10 {handshake.bb = 1 : ui32, handshake.name = "br2"} : <i32>
    %15 = br %dataResult {handshake.bb = 1 : ui32, handshake.name = "br3"} : <i32>
    %16 = br %result {handshake.bb = 1 : ui32, handshake.name = "br4"} : <>
    %17 = mux %25#0 [%13#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %19 = trunci %18#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i5>
    %20 = constant %26 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = -1 : i5} : <>, <i5>
    %21 = mux %25#1 [%14, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %25#2 [%13#0, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %25#3 [%15, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %result_4, %index_5 = control_merge [%16, %trueResult_32]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %25:4 = fork [4] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %27 = addi %19, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i5>
    %addressResult_6, %dataResult_7 = load[%27] %outputs#1 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i5>, <i32>, <i5>, <i32>
    %28 = cmpi sgt, %dataResult_7, %24#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %29:5 = fork [5] %28 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %29#4, %21 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %29#3, %22 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %29#2, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %29#1, %18#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %30 = trunci %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i32> to <i5>
    %trueResult_16, %falseResult_17 = cond_br %29#0, %result_4 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %31 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %32 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %33 = merge %trueResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %34 = merge %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %35:3 = fork [3] %34 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %36 = trunci %35#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i5>
    %37 = constant %43#0 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = -1 : i5} : <>, <i5>
    %38 = trunci %35#1 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i32> to <i5>
    %result_18, %index_19 = control_merge [%trueResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink2"} : <i1>
    %39:4 = fork [4] %result_18 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %40 = constant %39#1 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i32} : <>, <i32>
    %41 = constant %39#3 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = 0 : i32} : <>, <i32>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <>
    %44 = constant %43#1 {handshake.bb = 3 : ui32, handshake.name = "constant5", value = -1 : i32} : <>, <i32>
    %45 = addi %36, %37 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i5>
    %addressResult_20, %dataResult_21 = load[%45] %outputs#2 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_22, %dataResult_23 = store[%38] %dataResult_21 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "store4", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i5>, <i32>, <i5>, <i32>
    %46 = addi %35#2, %44 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %48 = cmpi sgt, %47#1, %41 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %49:6 = fork [6] %48 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_24, %falseResult_25 = cond_br %49#5, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink3"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %49#4, %31 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %49#3, %32 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %49#2, %33 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %49#1, %39#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %50 = constant %39#0 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = false} : <>, <i1>
    %trueResult_34, %falseResult_35 = cond_br %49#0, %50 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    sink %trueResult_34 {handshake.name = "sink4"} : <i1>
    %51 = extui %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i1> to <i5>
    %52 = mux %57#0 [%30, %51] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = mux %57#1 [%falseResult_9, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %54:2 = fork [2] %53 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i32>
    %55 = mux %57#2 [%falseResult_11, %falseResult_29] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %56 = mux %57#3 [%falseResult_13, %falseResult_31] {handshake.bb = 4 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%falseResult_17, %falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %57:4 = fork [4] %index_37 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i1>
    %58:2 = fork [2] %result_36 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <>
    %59 = constant %58#0 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %60 = source {handshake.bb = 4 : ui32, handshake.name = "source2"} : <>
    %61 = constant %60 {handshake.bb = 4 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %addressResult_38, %dataResult_39 = store[%52] %56 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "store3", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load0", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load1", loopDepth : 0, distance : 0, isActive : true}, {dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i5>, <i32>, <i5>, <i32>
    %62 = addi %55, %61 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i32>
    %63:2 = fork [2] %62 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i32>
    %64 = cmpi slt, %63#1, %54#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i32>
    %65:3 = fork [3] %64 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %65#2, %63#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink5"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %65#1, %54#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink6"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %65#0, %58#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %result_46, %index_47 = control_merge [%falseResult_3, %falseResult_45]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    sink %index_47 {handshake.name = "sink7"} : <i1>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

