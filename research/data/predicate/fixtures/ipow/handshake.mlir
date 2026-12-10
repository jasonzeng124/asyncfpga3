module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 1 : i32} : <>, <i32>
    %3 = cmpi sgt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_4, %falseResult_5 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %4 = mux %index [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %5 = mux %index [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%trueResult_2, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %8 = constant %7 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %9 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 0 : i32} : <>, <i32>
    %11 = andi %5, %8 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i32>
    %12 = cmpi eq, %11, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %13 = muli %6, %4 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %14 = select %12[%6, %13] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %15 = muli %4, %4 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %16 = shrsi %5, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %17 = cmpi sgt, %16, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %18 = andi %16, %8 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i32>
    %19 = cmpi eq, %18, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %20 = muli %14, %15 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %21 = select %19[%14, %20] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %22 = muli %15, %15 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %23 = shrsi %16, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %24 = cmpi sgt, %23, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %25 = select %17[%21, %14] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %26 = select %17[%22, %15] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %27 = select %17[%23, %16] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %28 = andi %17, %24 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %29 = andi %23, %8 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i32>
    %30 = cmpi eq, %29, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %31 = muli %21, %22 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %32 = select %30[%21, %31] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %33 = muli %22, %22 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %34 = shrsi %23, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %35 = cmpi sgt, %34, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %36 = select %28[%32, %25] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %37 = select %28[%33, %26] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %38 = select %28[%34, %27] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %39 = andi %28, %35 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %40 = andi %34, %8 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i32>
    %41 = cmpi eq, %40, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %42 = muli %32, %33 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %43 = select %41[%32, %42] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %44 = muli %33, %33 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %45 = shrsi %34, %8 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %46 = cmpi sgt, %45, %10 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %47 = select %39[%43, %36] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %48 = select %39[%44, %37] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %49 = select %39[%45, %38] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %50 = andi %39, %46 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %50, %48 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %50, %49 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %50, %47 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %50, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %51 = mux %index_15 [%falseResult_3, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %51, %arg2 : <i32>, <>
  }
}

