module {
  handshake.func @fibcall(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 2 : i32} : <>, <i32>
    %4 = cmpi slt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %8 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink2"} : <i1>
    %10:5 = fork [5] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %11 = constant %10#4 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -2 : i32} : <>, <i32>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i32} : <>, <i32>
    %16 = addi %9#1, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %18 = trunci %17#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %19 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %20 = addi %9#0, %13 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %21 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %22 = cmpi ult, %20, %11 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %23:5 = fork [5] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %24 = constant %10#1 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %23#1, %24 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    sink %falseResult_5 {handshake.name = "sink3"} : <i1>
    %25 = extui %trueResult_4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %27 = constant %10#2 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = true} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %23#2, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %23#0, %21 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    %trueResult_10, %falseResult_11 = cond_br %23#4, %10#3 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_12, %falseResult_13 = cond_br %23#3, %17#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink5"} : <i32>
    %29 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %30 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %result_14, %index_15 = control_merge [%falseResult_11]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink6"} : <i1>
    %33:3 = fork [3] %result_14 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = subi %29, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %35 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = false} : <>, <i1>
    %36 = br %35 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = constant %33#1 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = true} : <>, <i1>
    %40 = br %39 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %41 = extui %40 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i1> to <i32>
    %42 = br %31#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i1>
    %43 = br %34 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %44 = br %33#2 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <>
    %45 = mux %52#1 [%38#0, %falseResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %46 = mux %52#2 [%41, %falseResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i32>
    %48 = mux %52#3 [%38#1, %falseResult_27] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %49 = mux %52#0 [%42, %falseResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %50 = mux %52#4 [%43, %falseResult_29] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %result_16, %index_17 = control_merge [%44, %falseResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %52:5 = fork [5] %index_17 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %55 = addi %47#1, %45 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %57 = addi %56#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %58 = addi %48, %54 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %60 = cmpi eq, %59#1, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %61:6 = fork [6] %60 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %61#5, %57 {handshake.bb = 3 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %62:2 = fork [2] %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %61#4, %56#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_22, %falseResult_23 = cond_br %61#0, %49 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i1>
    %trueResult_24, %falseResult_25 = cond_br %61#3, %result_16 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %61#2, %59#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink7"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %61#1, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink8"} : <i32>
    %63 = mux %67#1 [%26#0, %62#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %64 = mux %67#2 [%26#1, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = mux %67#3 [%28, %62#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %67#0 [%trueResult_8, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i1>, <i1>] to <i1>
    %result_30, %index_31 = control_merge [%trueResult_10, %trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %67:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant16", value = false} : <>, <i1>
    %70 = cmpi ne, %66, %69 {handshake.bb = 4 : ui32, handshake.name = "cmpi3"} : <i1>
    %71 = addi %65, %64 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %72 = select %70[%71, %63] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %73 = br %72 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <i32>
    %74 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <>
    %75 = mux %index_33 [%7, %73] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%trueResult_0, %74]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    sink %result_32 {handshake.name = "sink9"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %75, %0#1 : <i32>, <>
  }
}

