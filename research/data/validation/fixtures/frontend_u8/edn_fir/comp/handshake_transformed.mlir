module {
  handshake.func @edn_fir(%arg0: memref<100xi16>, %arg1: memref<50xi16>, %arg2: memref<50xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["array1", "coeff", "output", "array1_start", "coeff_start", "output_start", "start"], resNames = ["array1_end", "coeff_end", "output_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<50xi32>] %arg5 (%46, %addressResult_15, %dataResult_16) %58#2 {connectedBlocks = [3 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i6>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<50xi16>] %arg4 (%addressResult_5) %58#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i6>) -> !handshake.channel<i16>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<100xi16>] %arg3 (%addressResult) %58#0 {connectedBlocks = [2 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i7>) -> !handshake.channel<i16>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i6>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i6>, <i6>] to <i6>
    %result, %index = control_merge [%4, %trueResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = false} : <>, <i1>
    %8 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = extui %9#1 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i64>
    %11 = extui %9#0 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i6>
    %12 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i6>
    %13 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <>
    %14 = mux %23#2 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %23#1 [%11, %trueResult_7] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i6>, <i6>] to <i6>
    %16:3 = fork [3] %15 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i6>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i6> to <i7>
    %18 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i6> to <i7>
    %19 = constant %25 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 1 : i7} : <>, <i7>
    %20 = mux %23#0 [%12, %trueResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i6>, <i6>] to <i6>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i6>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i6> to <i7>
    %result_3, %index_4 = control_merge [%13, %trueResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:3 = fork [3] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %25 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %26 = addi %22, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i7>
    %addressResult, %dataResult = load[%26] %outputs_1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i7>, <i16>, <i7>, <i16>
    %27 = extsi %dataResult {handshake.bb = 2 : ui32, handshake.name = "extsi0"} : <i16> to <i32>
    %addressResult_5, %dataResult_6 = load[%16#1] %outputs {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i6>, <i16>, <i6>, <i16>
    %28 = extsi %dataResult_6 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %29 = muli %27, %28 {handshake.bb = 2 : ui32, handshake.name = "muli0"} : <i32>
    %30 = extsi %29 {handshake.bb = 2 : ui32, handshake.name = "extsi2"} : <i32> to <i64>
    %31 = addi %14, %30 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %32 = addi %18, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i7>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i7>
    %34 = trunci %33#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i7> to <i6>
    %35 = constant %24 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 50 : i7} : <>, <i7>
    %36 = cmpi ult, %33#1, %35 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i7>
    %37:4 = fork [4] %36 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %trueResult, %falseResult = cond_br %37#2, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %38 = trunci %falseResult {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i47>
    %trueResult_7, %falseResult_8 = cond_br %37#0, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i6>
    sink %falseResult_8 {handshake.name = "sink0"} : <i6>
    %trueResult_9, %falseResult_10 = cond_br %37#1, %21#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i6>
    %trueResult_11, %falseResult_12 = cond_br %37#3, %result_3 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %39 = merge %38 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i47>
    %40 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 15 : i47} : <>, <i47>
    %41 = merge %falseResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i6>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i6>
    %43 = extui %42#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i7>
    %44 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 1 : i7} : <>, <i7>
    %result_13, %index_14 = control_merge [%falseResult_12]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_14 {handshake.name = "sink1"} : <i1>
    %45:2 = fork [2] %result_13 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <>
    %46 = constant %45#0 {handshake.bb = 3 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %50 = shrui %39, %40 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i47>
    %51 = trunci %50 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i47> to <i32>
    %addressResult_15, %dataResult_16 = store[%42#0] %51 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i6>, <i32>, <i6>, <i32>
    %52 = addi %43, %44 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i7>
    %53:2 = fork [2] %52 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i7>
    %54 = trunci %53#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i7> to <i6>
    %55 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 50 : i7} : <>, <i7>
    %56 = cmpi ult, %53#1, %55 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i7>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult_17, %falseResult_18 = cond_br %57#0, %54 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i6>
    sink %falseResult_18 {handshake.name = "sink2"} : <i6>
    %trueResult_19, %falseResult_20 = cond_br %57#1, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %result_21, %index_22 = control_merge [%falseResult_20]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_22 {handshake.name = "sink3"} : <i1>
    %58:3 = fork [3] %result_21 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

