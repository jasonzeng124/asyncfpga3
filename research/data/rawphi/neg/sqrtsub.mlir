module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %9 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10 = mux %14#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %14#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %14#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:5 = fork [5] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 2 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 6 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 8 : i32} : <>, <i32>
    %27 = subi %10, %13#4 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %28:3 = fork [3] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %29 = addi %13#3, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %30:3 = fork [3] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = cmpi slt, %28#2, %30#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %32 = subi %28#1, %30#1 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 4 : i32} : <>, <i32>
    %34 = addi %13#2, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %36 = cmpi slt, %33#1, %35#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %37 = cmpi sge, %28#0, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %38 = andi %37, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %39 = ori %31, %38 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %40:2 = fork [2] %39 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %41 = subi %33#0, %35#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %43 = addi %13#1, %24 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %45 = cmpi slt, %42#1, %44#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %46 = xori %40#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %47 = andi %46, %45 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %48 = ori %40#0, %47 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %50 = subi %42#0, %44#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %52 = addi %13#0, %26 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 4 : i32} : <>, <i32>
    %54 = addi %11, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %55 = cmpi slt, %51#1, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %56 = xori %49#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %57 = andi %56, %55 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %58 = ori %49#0, %57 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %59#3, %54 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %59#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %59#1, %51#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %59#0, %53#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %60 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %60, %0#2 : <i32>, <>
  }
}

