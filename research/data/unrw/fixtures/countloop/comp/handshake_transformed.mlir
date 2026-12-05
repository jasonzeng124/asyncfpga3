module {
  handshake.func @countloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %8 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %11 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i32} : <>, <i32>
    %18 = addi %9#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %20 = cmpi ult, %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#4, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %25 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %26 = merge %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %27 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %result_16, %index_17 = control_merge [%falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_17 {handshake.name = "sink6"} : <i1>
    %30:2 = fork [2] %result_16 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = -2 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %37 = subi %26, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %39 = addi %38#1, %33#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %40 = shrui %39, %36#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = shli %40, %36#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %42 = addi %38#0, %33#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %43 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %44 = br %43 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %45 = extui %44 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %47 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i32>
    %48 = br %28#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i1>
    %49 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %50 = br %42 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %51 = br %30#1 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <>
    %52 = mux %61#1 [%46#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %54 = mux %61#2 [%46#1, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %61#3 [%47, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %57 = mux %61#0 [%48, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %58 = mux %61#4 [%49, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %59 = mux %61#5 [%50, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %60:2 = fork [2] %59 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %result_18, %index_19 = control_merge [%51, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %61:6 = fork [6] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %66 = addi %54, %53#3 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %67 = xori %66, %56#2 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %68 = addi %53#2, %65 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %69 = addi %67, %68 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %70 = xori %69, %56#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %71 = addi %53#1, %63 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %72 = cmpi ne, %53#0, %60#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %73:7 = fork [7] %72 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %73#6, %71 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %73#5, %70 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %73#4, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %73#0, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i1>
    %trueResult_28, %falseResult_29 = cond_br %73#3, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %73#2, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink8"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %73#1, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %74 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %75 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %76 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i1>
    %77 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_34, %index_35 = control_merge [%falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_35 {handshake.name = "sink9"} : <i1>
    %78 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %79 = constant %78 {handshake.bb = 4 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %80 = addi %77, %79 {handshake.bb = 4 : ui32, handshake.name = "addi7"} : <i32>
    %81 = br %74 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %82:2 = fork [2] %81 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %83 = br %80 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %84 = br %75 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %85 = br %76 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i1>
    %86 = br %result_34 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <>
    %87 = mux %92#1 [%24#0, %82#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %88 = mux %92#2 [%24#1, %83] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %89 = mux %92#3 [%24#2, %82#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %90 = mux %92#4 [%trueResult_8, %84] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %91 = mux %92#0 [%trueResult_10, %85] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_36, %index_37 = control_merge [%trueResult_12, %86]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %92:5 = fork [5] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork20"} : <i1>
    %93 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %94 = constant %93 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %95 = cmpi ne, %91, %94 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %96 = addi %89, %88 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %97 = xori %96, %90 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i32>
    %98 = select %95[%97, %87] {handshake.bb = 5 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %99 = br %98 {handshake.bb = 5 : ui32, handshake.name = "br14"} : <i32>
    %100 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br15"} : <>
    %101 = mux %index_39 [%6, %99] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_3, %100]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    sink %result_38 {handshake.name = "sink10"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %101, %0#1 : <i32>, <>
  }
}

