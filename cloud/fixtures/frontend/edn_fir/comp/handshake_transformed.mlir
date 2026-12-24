module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%59, %addressResult_19, %dataResult_20) %71#2 {connectedBlocks = [3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5, %addressResult_9) %71#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i6>, !handshake.channel<i6>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult, %addressResult_7) %71#0 {connectedBlocks = [2 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i7>, !handshake.channel<i7>) -> (!handshake.channel<i16>, !handshake.channel<i16>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%4, %trueResult_23]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = extui %9#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %11 = extui %9#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %12 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i6>
    %13 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <>
    %14 = mux %26#2 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %26#1 [%11, %trueResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %16:4 = fork [4] %15 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %18 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %19 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i7} : <>, <i7>
    %20 = extui %16#3 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %21 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i7} : <>, <i7>
    %22 = mux %26#0 [%12, %trueResult_13] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %23:3 = fork [3] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %24 = extui %23#0 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %25 = extui %23#2 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%13, %trueResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = addi %25, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%30] %outputs_1#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %31 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%16#1] %outputs#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %32 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %33 = muli %31, %32 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %34 = extsi %33 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %35 = addi %14, %34 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %36 = addi %20, %21 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %38 = addi %24, %37#0 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i7>
    %addressResult_7, %dataResult_8 = load[%38] %outputs_1#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i7>, <i16>, <i7>, <i16>
    %39 = extsi %dataResult_8 {handshake.bb = 2 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %40 = trunci %37#1 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %addressResult_9, %dataResult_10 = load[%40] %outputs#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i6>, <i16>, <i6>, <i16>
    %41 = extsi %dataResult_10 {handshake.bb = 2 : ui32, handshake.name = "extsi4"} : <i16> to <i32>
    %42 = muli %39, %41 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %43 = extsi %42 {handshake.bb = 2 : ui32, handshake.name = "extsi5"} : <i32> to <i64>
    %44 = addi %35, %43 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %45 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i7>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i7>
    %47 = trunci %46#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i7> to <i6>
    %48 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 50 : i7} : <>, <i7>
    %49 = cmpi ult, %46#1, %48 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult, %falseResult = cond_br %50#2, %44 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %51 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i47>
    %trueResult_11, %falseResult_12 = cond_br %50#0, %47 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_12 {handshake.name = "sink0"} : <i6>
    %trueResult_13, %falseResult_14 = cond_br %50#1, %23#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %trueResult_15, %falseResult_16 = cond_br %50#3, %result_3 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %52 = merge %51 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i47>
    %53 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 15 : i47} : <>, <i47>
    %54 = merge %falseResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i6>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i6>
    %56 = extui %55#1 {handshake.bb = 3 : ui32, handshake.name = "extui8"} : <i6> to <i7>
    %57 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 1 : i7} : <>, <i7>
    %result_17, %index_18 = control_merge [%falseResult_16]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_18 {handshake.name = "sink1"} : <i1>
    %58:2 = fork [2] %result_17 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %59 = constant %58#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = shrui %52, %53 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %64 = trunci %63 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %addressResult_19, %dataResult_20 = store[%55#0] %64 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i6>, <i32>, <i6>, <i32>
    %65 = addi %56, %57 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i7>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i7>
    %67 = trunci %66#0 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i7> to <i6>
    %68 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 50 : i7} : <>, <i7>
    %69 = cmpi ult, %66#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %70#0, %67 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_22 {handshake.name = "sink2"} : <i6>
    %trueResult_23, %falseResult_24 = cond_br %70#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %result_25, %index_26 = control_merge [%falseResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_26 {handshake.name = "sink3"} : <i1>
    %71:3 = fork [3] %result_25 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

