module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %14#0 [%5#1, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %14#1 [%7, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %14#2 [%5#0, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:5 = fork [5] %12 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -1 : i32} : <>, <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %20:4 = fork [4] %19 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %21 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %22 = shrsi %21, %20#3 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %23:7 = fork [7] %22 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %24 = muli %23#5, %23#6 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %25 = cmpi eq, %24, %13#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %27 = muli %23#3, %23#4 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %28 = cmpi slt, %27, %13#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %30 = addi %23#2, %20#2 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %31 = addi %23#1, %17#1 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %32 = select %29#1[%30, %11#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %34 = select %29#0[%9#0, %31] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %36 = cmpi sgt, %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %38 = addi %33#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %39 = shrsi %38, %20#1 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %40:7 = fork [7] %39 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %41 = muli %40#5, %40#6 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %42 = cmpi eq, %41, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %44 = muli %40#3, %40#4 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %45 = cmpi slt, %44, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %47 = addi %40#2, %20#0 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %48 = addi %40#1, %17#0 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %49 = select %46#1[%47, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %51 = select %46#0[%35#1, %48] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %52:3 = fork [3] %51 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %53 = cmpi sgt, %50#1, %52#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %54 = ori %26#1, %37#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %55 = ori %54, %43#1 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %56 = ori %55, %53 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %57:5 = fork [5] %56 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i1>
    %58 = select %43#0[%40#0, %52#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %59 = select %37#0[%35#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %60 = select %26#0[%23#0, %59] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %57#4, %60 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_5 {handshake.name = "sink1"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %57#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %57#2, %52#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink2"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %57#1, %50#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink3"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %57#0, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink4"} : <i32>
    %61 = mux %index_15 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink5"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %61, %0#1 : <i32>, <>
  }
}

