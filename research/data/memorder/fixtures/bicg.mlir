module {
  handshake.func @bicg(%arg0: memref<900xi32>, %arg1: memref<30xi32>, %arg2: memref<30xi32>, %arg3: memref<30xi32>, %arg4: memref<30xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, %arg9: !handshake.control<>, %arg10: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "s", "q", "p", "r", "a_start", "s_start", "q_start", "p_start", "r_start", "start"], resNames = ["out0", "a_end", "s_end", "q_end", "p_end", "r_end", "end"]} {
    %0:3 = fork [3] %arg10 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<30xi32>] %arg9 (%addressResult_14) %82#4 {connectedBlocks = [2 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i5>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<30xi32>] %arg8 (%addressResult_18) %82#3 {connectedBlocks = [2 : i32], handshake.name = "mem_controller6"} :    (!handshake.channel<i5>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<30xi32>] %arg7 (%addressResult, %72, %addressResult_32, %dataResult_33) %82#2 {connectedBlocks = [1 : i32, 3 : i32], handshake.name = "mem_controller7"} :    (!handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_4, %memEnd_5 = mem_controller[%arg1 : memref<30xi32>] %arg6 (%31, %addressResult_12, %addressResult_16, %dataResult_17) %82#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller8"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_6, %memEnd_7 = mem_controller[%arg0 : memref<900xi32>] %arg5 (%addressResult_10) %82#0 {connectedBlocks = [2 : i32], handshake.name = "mem_controller9"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i1> to <i5>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <>
    %5 = mux %index [%3, %trueResult_34] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6:4 = fork [4] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%4, %trueResult_36]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %addressResult, %dataResult = load[%6#2] %outputs_2 {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %9 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %11 = br %dataResult {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %12 = br %6#3 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i5>
    %13 = br %6#0 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i5>
    %14 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i5>
    %15 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %16 = mux %29#3 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %17:5 = fork [5] %16 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %19 = extui %17#4 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %20 = constant %33 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %21 = mux %29#4 [%11, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %22 = mux %29#2 [%12, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %23 = mux %29#0 [%13, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %26:4 = fork [4] %25 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i64>
    %27 = mux %29#1 [%14, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i5>
    %result_8, %index_9 = control_merge [%15, %trueResult_28]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %29:5 = fork [5] %index_9 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i1>
    %30:2 = fork [2] %result_8 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <>
    %31 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %32 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %33 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 4 : i64} : <>, <i64>
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i64} : <>, <i64>
    %38 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %39 = constant %38 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 2 : i64} : <>, <i64>
    %40 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %41 = constant %40 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 1 : i64} : <>, <i64>
    %42 = shli %26#0, %41 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %43 = trunci %42 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %44 = shli %26#1, %39 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %45 = trunci %44 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %46 = addi %43, %45 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %47 = shli %26#2, %37 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %48 = trunci %47 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %49 = shli %26#3, %35 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %50 = trunci %49 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %51 = addi %48, %50 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i10>
    %52 = addi %46, %51 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %53 = addi %52, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult_10, %dataResult_11 = load[%53] %outputs_6 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %54:2 = fork [2] %dataResult_11 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %addressResult_12, %dataResult_13 = load[%17#3] %outputs_4 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_14, %dataResult_15 = load[%28#0] %outputs {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i5>, <i32>, <i5>, <i32>
    %55 = muli %dataResult_15, %54#0 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %56 = addi %dataResult_13, %55 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %addressResult_16, %dataResult_17 = store[%17#2] %56 {handshake.bb = 2 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load2", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i5>, <i32>, <i5>, <i32>
    %addressResult_18, %dataResult_19 = load[%17#1] %outputs_0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load5"} : <i5>, <i32>, <i5>, <i32>
    %57 = muli %54#1, %dataResult_19 {handshake.bb = 2 : ui32, handshake.name = "muli2"} : <i32>
    %58 = addi %21, %57 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %59 = addi %19, %20 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i6>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i6>
    %61 = trunci %60#0 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i6> to <i5>
    %62 = constant %32 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 30 : i6} : <>, <i6>
    %63 = cmpi ult, %60#1, %62 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %64:6 = fork [6] %63 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i1>
    %trueResult, %falseResult = cond_br %64#0, %61 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %64#4, %58 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %64#3, %22 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    %trueResult_24, %falseResult_25 = cond_br %64#1, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink1"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %64#2, %28#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink2"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %64#5, %30#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %65 = merge %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %67 = merge %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i5>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i5>
    %69 = extui %68#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %70 = constant %74 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i6} : <>, <i6>
    %result_30, %index_31 = control_merge [%falseResult_29]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_31 {handshake.name = "sink3"} : <i1>
    %71:2 = fork [2] %result_30 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <>
    %72 = constant %71#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %addressResult_32, %dataResult_33 = store[%68#0] %66#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i5>, <i32>, <i5>, <i32>
    %75 = addi %69, %70 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i6>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i6>
    %77 = trunci %76#0 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %78 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i6} : <>, <i6>
    %79 = cmpi ult, %76#1, %78 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %80#0, %77 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_35 {handshake.name = "sink4"} : <i5>
    %trueResult_36, %falseResult_37 = cond_br %80#1, %71#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_38, %falseResult_39 = cond_br %80#2, %66#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_38 {handshake.name = "sink5"} : <i32>
    %81 = merge %falseResult_39 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %result_40, %index_41 = control_merge [%falseResult_37]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_41 {handshake.name = "sink6"} : <i1>
    %82:5 = fork [5] %result_40 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %81, %memEnd_7, %memEnd_5, %memEnd_3, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>, <>, <>, <>
  }
}

