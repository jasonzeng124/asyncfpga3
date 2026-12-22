module {
  handshake.func @gv1(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["p", "q", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -2147483648 : i32} : <>, <i32>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %4 = cmpi sgt, %1#1, %3#1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:6 = fork [6] %4 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %5#5, %3#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#4, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#3, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_3 {handshake.name = "sink0"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#2, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_6 {handshake.name = "sink1"} : <i1>
    %7 = extui %falseResult_7 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -5 : i4} : <>, <i4>
    %trueResult_8, %falseResult_9 = cond_br %5#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i4>
    sink %trueResult_8 {handshake.name = "sink2"} : <i4>
    %9 = extsi %falseResult_9 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i4> to <i32>
    %10 = mux %15#0 [%trueResult, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %12 = mux %15#1 [%trueResult_0, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#2 [%trueResult_2, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = -2147483608 : i32} : <>, <i32>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 28 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -1640531535 : i32} : <>, <i32>
    %25 = muli %11#3, %24 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %26 = xori %25, %14#2 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %27 = shrsi %26, %22 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %28 = cmpi sgt, %11#2, %20#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %29 = addi %11#1, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %31 = cmpi slt, %30#1, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %32 = cmpi sle, %11#0, %20#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %33 = andi %32, %31 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %34#5, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %34#4, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %34#3, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink3"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %34#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_18, %falseResult_19 = cond_br %34#1, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_18 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %34#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i1>
    sink %trueResult_20 {handshake.name = "sink5"} : <i1>
    %35 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %36 = merge %falseResult_19 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %37 = merge %falseResult_21 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %38:7 = fork [7] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %39 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_22, %index_23 = control_merge [%falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink6"} : <i1>
    %40:4 = fork [4] %result_22 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %41 = constant %40#3 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -2147483606 : i32} : <>, <i32>
    %42 = constant %40#2 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -2147483438 : i32} : <>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %38#6, %41 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink7"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %38#5, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %38#4, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %38#3, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %38#2, %40#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %38#1, %39 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink9"} : <i32>
    %43 = constant %40#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = -5 : i4} : <>, <i4>
    %trueResult_36, %falseResult_37 = cond_br %38#0, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i4>
    sink %falseResult_37 {handshake.name = "sink10"} : <i4>
    %44 = extsi %trueResult_36 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i4> to <i32>
    %45 = mux %49#0 [%falseResult, %trueResult_24, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %46 = mux %49#1 [%7, %falseResult_27, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %47 = mux %49#2 [%9, %trueResult_28, %44] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %48 = mux %49#3 [%falseResult_1, %falseResult_31, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%falseResult_5, %falseResult_33, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>, <>] to <>, <i2>
    %49:4 = fork [4] %index_39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i2>
    sink %result_38 {handshake.name = "sink11"} : <>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 33 : i32} : <>, <i32>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = -1640531527 : i32} : <>, <i32>
    %54 = xori %48, %53 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %56 = addi %45, %51 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %57 = addi %56, %47 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %58 = addi %57, %55#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %59 = xori %58, %46 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %60 = xori %59, %55#0 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %60, %0#2 : <i32>, <>
  }
}

