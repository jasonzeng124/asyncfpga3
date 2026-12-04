module {
  handshake.func @atax(%arg0: memref<400xi32>, %arg1: memref<20xi32>, %arg2: memref<20xi32>, %arg3: memref<20xi32>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["A", "x", "y", "tmp", "A_start", "x_start", "y_start", "tmp_start", "start"], resNames = ["A_end", "x_end", "y_end", "tmp_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg3 : memref<20xi32>] %arg7 (%addressResult, %99, %addressResult_42, %dataResult_43) %108#3 {connectedBlocks = [1 : i32, 5 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i5>, !handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg2 : memref<20xi32>] %arg6 (%72, %addressResult_24, %addressResult_28, %dataResult_29) %108#2 {connectedBlocks = [4 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i5>, !handshake.channel<i5>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg1 : memref<20xi32>] %arg5 (%addressResult_10) %108#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller6"} :    (!handshake.channel<i5>) -> !handshake.channel<i32>
    %outputs_4:2, %memEnd_5 = mem_controller[%arg0 : memref<400xi32>] %arg4 (%addressResult_8, %addressResult_26) %108#0 {connectedBlocks = [2 : i32, 4 : i32], handshake.name = "mem_controller7"} :    (!handshake.channel<i9>, !handshake.channel<i9>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%3, %trueResult_44] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%4, %trueResult_46]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %addressResult, %dataResult = load[%6#1] %outputs {handshake.bb = 1 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i5>, <i32>, <i5>, <i32>
    %8 = br %dataResult {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %9 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = false} : <>, <i1>
    %10 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i5>
    %12 = br %6#2 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i5>
    %13 = br %6#0 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i5>
    %14 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %15 = mux %26#3 [%8, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %26#2 [%11, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %17:3 = fork [3] %16 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %18 = extui %17#0 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i9>
    %19 = extui %17#2 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i5> to <i6>
    %20 = constant %28 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %21 = mux %26#1 [%12, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %22 = mux %26#0 [%13, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i5> to <i64>
    %25:2 = fork [2] %24 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i64>
    %result_6, %index_7 = control_merge [%14, %trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %26:4 = fork [4] %index_7 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %27 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %28 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 4 : i64} : <>, <i64>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 2 : i64} : <>, <i64>
    %33 = shli %25#0, %32 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %34 = trunci %33 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i9>
    %35 = shli %25#1, %30 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %36 = trunci %35 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i9>
    %37 = addi %34, %36 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i9>
    %38 = addi %37, %18 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i9>
    %addressResult_8, %dataResult_9 = load[%38] %outputs_4#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i9>, <i32>, <i9>, <i32>
    %addressResult_10, %dataResult_11 = load[%17#1] %outputs_2 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i5>, <i32>, <i5>, <i32>
    %39 = muli %dataResult_9, %dataResult_11 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %40 = addi %15, %39 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %41 = addi %19, %20 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i6>
    %43 = trunci %42#0 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i6> to <i5>
    %44 = constant %27 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 20 : i6} : <>, <i6>
    %45 = cmpi ult, %42#1, %44 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %46:5 = fork [5] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult, %falseResult = cond_br %46#3, %40 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %46#0, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_13 {handshake.name = "sink0"} : <i5>
    %trueResult_14, %falseResult_15 = cond_br %46#2, %21 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_16, %falseResult_17 = cond_br %46#1, %23#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_17 {handshake.name = "sink1"} : <i5>
    %trueResult_18, %falseResult_19 = cond_br %46#4, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %47 = merge %falseResult {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %48 = merge %falseResult_15 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i5>
    %result_20, %index_21 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_21 {handshake.name = "sink2"} : <i1>
    %50:2 = fork [2] %result_20 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <>
    %51 = constant %50#0 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = false} : <>, <i1>
    %52 = br %51 {handshake.bb = 3 : ui32, handshake.name = "br10"} : <i1>
    %53 = extui %52 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i1> to <i5>
    %54 = br %49#1 {handshake.bb = 3 : ui32, handshake.name = "br11"} : <i5>
    %55 = br %47 {handshake.bb = 3 : ui32, handshake.name = "br12"} : <i32>
    %56 = br %49#0 {handshake.bb = 3 : ui32, handshake.name = "br13"} : <i5>
    %57 = br %50#1 {handshake.bb = 3 : ui32, handshake.name = "br14"} : <>
    %58 = mux %70#2 [%53, %trueResult_30] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %59:4 = fork [4] %58 {handshake.bb = 4 : ui32, handshake.name = "fork11"} : <i5>
    %60 = extui %59#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i9>
    %61 = extui %59#3 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %62 = constant %74 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 1 : i6} : <>, <i6>
    %63 = mux %70#1 [%54, %trueResult_32] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %64 = mux %70#3 [%55, %trueResult_34] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %65:2 = fork [2] %64 {handshake.bb = 4 : ui32, handshake.name = "fork12"} : <i32>
    %66 = mux %70#0 [%56, %trueResult_36] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %67:2 = fork [2] %66 {handshake.bb = 4 : ui32, handshake.name = "fork13"} : <i5>
    %68 = extui %67#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i5> to <i64>
    %69:2 = fork [2] %68 {handshake.bb = 4 : ui32, handshake.name = "fork14"} : <i64>
    %result_22, %index_23 = control_merge [%57, %trueResult_38]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %70:4 = fork [4] %index_23 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <i1>
    %71:2 = fork [2] %result_22 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <>
    %72 = constant %71#0 {handshake.bb = 4 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %73 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %74 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %75 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %77 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %78 = constant %77 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %addressResult_24, %dataResult_25 = load[%59#2] %outputs_0 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i5>, <i32>, <i5>, <i32>
    %79 = shli %69#0, %78 {handshake.bb = 4 : ui32, handshake.name = "shli2"} : <i64>
    %80 = trunci %79 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i64> to <i9>
    %81 = shli %69#1, %76 {handshake.bb = 4 : ui32, handshake.name = "shli3"} : <i64>
    %82 = trunci %81 {handshake.bb = 4 : ui32, handshake.name = "trunci4"} : <i64> to <i9>
    %83 = addi %80, %82 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i9>
    %84 = addi %83, %60 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i9>
    %addressResult_26, %dataResult_27 = load[%84] %outputs_4#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i9>, <i32>, <i9>, <i32>
    %85 = muli %dataResult_27, %65#1 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %86 = addi %dataResult_25, %85 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %addressResult_28, %dataResult_29 = store[%59#1] %86 {handshake.bb = 4 : ui32, handshake.deps = #handshake<deps[{dstAccess : "load3", loopDepth : 0, distance : 0, isActive : true}]>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i5>, <i32>, <i5>, <i32>
    %87 = addi %61, %62 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %88:2 = fork [2] %87 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i6>
    %89 = trunci %88#0 {handshake.bb = 4 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %90 = constant %73 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 20 : i6} : <>, <i6>
    %91 = cmpi ult, %88#1, %90 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %92:5 = fork [5] %91 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %92#0, %89 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink3"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %92#2, %63 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    %trueResult_34, %falseResult_35 = cond_br %92#3, %65#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %92#1, %67#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink4"} : <i5>
    %trueResult_38, %falseResult_39 = cond_br %92#4, %71#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %93 = merge %falseResult_33 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i5>
    %94:2 = fork [2] %93 {handshake.bb = 5 : ui32, handshake.name = "fork19"} : <i5>
    %95 = extui %94#1 {handshake.bb = 5 : ui32, handshake.name = "extui18"} : <i5> to <i6>
    %96 = constant %101 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %97 = merge %falseResult_35 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_40, %index_41 = control_merge [%falseResult_39]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_41 {handshake.name = "sink5"} : <i1>
    %98:2 = fork [2] %result_40 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <>
    %99 = constant %98#0 {handshake.bb = 5 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %100 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %101 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %addressResult_42, %dataResult_43 = store[%94#0] %97 {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store6"} : <i5>, <i32>, <i5>, <i32>
    %102 = addi %95, %96 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %103:2 = fork [2] %102 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i6>
    %104 = trunci %103#0 {handshake.bb = 5 : ui32, handshake.name = "trunci6"} : <i6> to <i5>
    %105 = constant %100 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 20 : i6} : <>, <i6>
    %106 = cmpi ult, %103#1, %105 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %107:2 = fork [2] %106 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_44, %falseResult_45 = cond_br %107#0, %104 {handshake.bb = 5 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_45 {handshake.name = "sink6"} : <i5>
    %trueResult_46, %falseResult_47 = cond_br %107#1, %98#1 {handshake.bb = 5 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %result_48, %index_49 = control_merge [%falseResult_47]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_49 {handshake.name = "sink7"} : <i1>
    %108:4 = fork [4] %result_48 {handshake.bb = 6 : ui32, handshake.name = "fork23"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_5, %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>, <>
  }
}

