module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg1 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = cmpi slt, %arg0, %0 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %1, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %1, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %1, %0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %2 = mux %index [%falseResult, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %3 = mux %index [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = mux %index [%falseResult, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = -1 : i32} : <>, <i32>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %9 = addi %3, %2 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %10 = shrsi %9, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %11 = muli %10, %10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %12 = cmpi eq, %11, %4 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %13 = muli %10, %10 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %14 = cmpi slt, %13, %4 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %15 = addi %10, %8 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %16 = addi %10, %6 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %17 = select %14[%15, %3] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %18 = select %14[%2, %16] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %19 = cmpi sgt, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %20 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %21 = shrsi %20, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %22 = muli %21, %21 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %23 = cmpi eq, %22, %4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %24 = muli %21, %21 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %25 = cmpi slt, %24, %4 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %26 = addi %21, %8 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %27 = addi %21, %6 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %28 = select %25[%26, %17] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %29 = select %25[%18, %27] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %30 = cmpi sgt, %28, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %31 = ori %12, %19 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %32 = ori %31, %23 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %33 = ori %32, %30 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %34 = select %23[%21, %29] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %35 = select %19[%18, %34] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %36 = select %12[%10, %35] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %33, %36 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %33, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %33, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %33, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %33, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %37 = mux %index_15 [%trueResult, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %37, %arg1 : <i32>, <>
  }
}

