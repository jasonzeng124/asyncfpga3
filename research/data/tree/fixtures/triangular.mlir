module {
  handshake.func @triangular(%arg0: memref<10xi32>, %arg1: !handshake.channel<i32>, %arg2: memref<100xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "n", "a", "x_start", "a_start", "start"], resNames = ["x_end", "a_end", "end"]} {
    %0:2 = fork [2] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %outputs:2, %memEnd = mem_controller[%arg2 : memref<100xi32>] %arg4 (%44, %addressResult, %addressResult_28, %addressResult_30, %dataResult_31) %77#1 {connectedBlocks = [3 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i7>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0, %memEnd_1 = mem_controller[%arg0 : memref<10xi32>] %arg3 (%addressResult_26) %77#0 {connectedBlocks = [3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i4>) -> !handshake.channel<i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i32} : <>, <i32>
    %6 = addi %1#2, %3 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %7 = cmpi sgt, %1#1, %5 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %8:3 = fork [3] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %8#2, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %8#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink1"} : <i32>
    %9:2 = fork [2] %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %8#0, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %10 = mux %13#0 [%falseResult_19, %falseResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %13#1 [%falseResult_21, %falseResult_37] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_23, %falseResult_39]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %13:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 0 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %18 = addi %12#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %19 = cmpi sgt, %12#1, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %20#3, %18 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %12#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %20#1, %10 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_11 {handshake.name = "sink4"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %20#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %21 = mux %24#0 [%trueResult, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %24#1 [%9#1, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %23 = mux %24#2 [%9#0, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %24:3 = fork [3] %index_15 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %26 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = -2 : i32} : <>, <i32>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %28 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %29 = addi %22, %26 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %31 = cmpi sgt, %30#1, %28 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %32:4 = fork [4] %31 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %32#3, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink5"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %32#2, %23 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %32#1, %21 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %32#0, %result_14 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %33 = mux %42#0 [%trueResult_16, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %34:3 = fork [3] %33 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %35 = mux %42#1 [%trueResult_18, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %36:2 = fork [2] %35 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %37 = trunci %36#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i7>
    %38 = mux %42#2 [%trueResult_20, %trueResult_36] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %39:3 = fork [3] %38 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i7>
    %41 = trunci %39#1 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i4>
    %result_24, %index_25 = control_merge [%trueResult_22, %trueResult_38]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %42:3 = fork [3] %index_25 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %43:2 = fork [2] %result_24 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %44 = constant %43#0 {handshake.bb = 3 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = -1 : i32} : <>, <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 3 : i64} : <>, <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i64} : <>, <i64>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %54 = extsi %34#2 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i32> to <i64>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %56 = shli %55#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %57 = trunci %56 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i7>
    %58 = shli %55#0, %50#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %59 = trunci %58 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i7>
    %60 = addi %57, %59 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %61 = addi %60, %40 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult, %dataResult = load[%61] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i32>, <i7>, <i32>
    %addressResult_26, %dataResult_27 = load[%41] %outputs_0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i4>, <i32>, <i4>, <i32>
    %62 = muli %dataResult, %dataResult_27 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %63 = extsi %34#1 {handshake.bb = 3 : ui32, handshake.name = "extsi3"} : <i32> to <i64>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %65 = shli %64#1, %53#0 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %66 = trunci %65 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i7>
    %67 = shli %64#0, %50#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i7>
    %69 = addi %66, %68 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i7>
    %70 = addi %69, %37 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i7>
    %71:2 = fork [2] %70 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i7>
    %addressResult_28, %dataResult_29 = load[%71#1] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i32>, <i7>, <i32>
    %72 = subi %dataResult_29, %62 {handshake.bb = 3 : ui32, handshake.name = "subi0"} : <i32>
    %addressResult_30, %dataResult_31 = store[%71#0] %72 {handshake.bb = 3 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i7>, <i32>, <i7>, <i32>
    %73 = addi %34#0, %47#1 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %75 = cmpi sgt, %74#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %76:4 = fork [4] %75 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %76#3, %74#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink6"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %76#2, %36#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %76#1, %39#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %76#0, %43#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %result_40, %index_41 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %index_41 {handshake.name = "sink7"} : <i1>
    %77:2 = fork [2] %result_40 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_1, %memEnd, %0#0 : <>, <>, <>
  }
}

