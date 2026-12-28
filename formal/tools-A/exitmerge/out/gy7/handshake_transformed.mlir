module {
  handshake.func @gy7(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["p", "q", "start"], resNames = ["out0", "end"]} {
    %0:6 = fork [6] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#5 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -2147483648 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:6 = fork [6] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#5, %3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %falseResult_1 {handshake.name = "sink0"} : <i1>
    %7 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -5 : i4} : <>, <i4>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i4>
    sink %falseResult_3 {handshake.name = "sink1"} : <i4>
    %9 = extsi %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i4> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#4, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %5#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %10 = mux %15#0 [%falseResult, %falseResult_17] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %12 = mux %15#1 [%falseResult_5, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = mux %15#2 [%falseResult_9, %falseResult_21] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14:3 = fork [3] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_7, %falseResult_19]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 2 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = -2147483608 : i32} : <>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 28 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -1640531535 : i32} : <>, <i32>
    %26 = muli %11#3, %25 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %27 = xori %26, %14#2 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %28 = shrsi %27, %23 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %29 = cmpi sgt, %11#2, %21#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %30:2 = fork [2] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %31 = addi %11#1, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %32:2 = fork [2] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %33 = trunci %32#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %34 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = -2 : i8} : <>, <i8>
    %35 = andi %33, %34 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i8>
    %36 = extui %35 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i32>
    %37 = cmpi eq, %36, %14#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %38 = cmpi sle, %11#0, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %39 = andi %38, %37 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %40 = ori %30#1, %39 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %41:6 = fork [6] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_10, %falseResult_11 = cond_br %41#5, %12 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %41#4, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink3"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %41#3, %30#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    sink %falseResult_15 {handshake.name = "sink4"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %41#2, %32#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %41#1, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %41#0, %14#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink5"} : <i32>
    %42 = merge %trueResult_10 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %43 = merge %trueResult_12 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %44 = merge %trueResult_14 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i1>
    %45:7 = fork [7] %44 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %46 = merge %trueResult_16 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_18]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_23 {handshake.name = "sink6"} : <i1>
    %47:4 = fork [4] %result_22 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %48 = constant %47#3 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = -2147483606 : i32} : <>, <i32>
    %49 = constant %47#2 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = -2147483438 : i32} : <>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %45#6, %48 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_25 {handshake.name = "sink7"} : <i32>
    %trueResult_26, %falseResult_27 = cond_br %45#5, %43 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %45#4, %49 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %45#3, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %45#2, %47#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <>
    %trueResult_34, %falseResult_35 = cond_br %45#1, %46 {handshake.bb = 2 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink9"} : <i32>
    %50 = constant %47#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = -5 : i4} : <>, <i4>
    %trueResult_36, %falseResult_37 = cond_br %45#0, %50 {handshake.bb = 2 : ui32, handshake.name = "cond_br21"} : <i1>, <i4>
    sink %falseResult_37 {handshake.name = "sink10"} : <i4>
    %51 = extsi %trueResult_36 {handshake.bb = 2 : ui32, handshake.name = "extsi1"} : <i4> to <i32>
    %52 = mux %56#0 [%trueResult, %trueResult_24, %trueResult_34] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %53 = mux %56#1 [%7, %falseResult_27, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %54 = mux %56#2 [%9, %trueResult_28, %51] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %55 = mux %56#3 [%trueResult_4, %falseResult_31, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_38, %index_39 = control_merge [%trueResult_6, %falseResult_33, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>, <>] to <>, <i2>
    %56:4 = fork [4] %index_39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i2>
    sink %result_38 {handshake.name = "sink11"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 33 : i32} : <>, <i32>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = -1640531527 : i32} : <>, <i32>
    %61 = xori %55, %60 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %63 = addi %52, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %64 = addi %63, %54 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %65 = addi %64, %62#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %66 = xori %65, %53 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %67 = xori %66, %62#0 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    end {handshake.bb = 3 : ui32, handshake.name = "end0"} %67, %0#2 : <i32>, <>
  }
}

