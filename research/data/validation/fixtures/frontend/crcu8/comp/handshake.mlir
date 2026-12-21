module {
  handshake.func @crcu8(%arg0: !handshake.channel<i8>, %arg1: !handshake.channel<i16>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i16>, !handshake.control<>) attributes {argNames = ["newval", "crc", "start"], resNames = ["out0", "end"]} {
    %0 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i8} : <>, <i8>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i8>
    %2 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i16>
    %3 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i8>
    %4 = br %arg2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i8>, <i8>] to <i8>
    %6 = mux %index [%2, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i16>, <i16>] to <i16>
    %7 = mux %index [%3, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i8>, <i8>] to <i8>
    %result, %index = control_merge [%4, %trueResult_4]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 8 : i8} : <>, <i8>
    %10 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %11 = constant %10 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 2 : i8} : <>, <i8>
    %12 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %13 = constant %12 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -32768 : i16} : <>, <i16>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %15 = constant %14 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i16} : <>, <i16>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 16386 : i16} : <>, <i16>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 1 : i8} : <>, <i8>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 0 : i8} : <>, <i8>
    %22 = trunci %6 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i16> to <i8>
    %23 = xori %5, %22 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i8>
    %24 = andi %23, %19 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i8>
    %25 = shrui %5, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i8>
    %26 = cmpi eq, %24, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i8>
    %27 = xori %6, %17 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i16>
    %28 = select %26[%6, %27] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %29 = shrui %28, %15 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %30 = ori %29, %13 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i16>
    %31 = select %26[%29, %30] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %32 = trunci %31 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i16> to <i8>
    %33 = xori %25, %32 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i8>
    %34 = andi %33, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i8>
    %35 = shrui %25, %19 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i8>
    %36 = cmpi eq, %34, %21 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i8>
    %37 = xori %31, %17 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i16>
    %38 = select %36[%31, %37] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i16>
    %39 = shrui %38, %15 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %40 = ori %39, %13 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i16>
    %41 = select %36[%39, %40] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i16>
    %42 = addi %7, %11 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %43 = cmpi ult, %42, %9 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i8>
    %trueResult, %falseResult = cond_br %43, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i8>
    %trueResult_0, %falseResult_1 = cond_br %43, %41 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i16>
    %trueResult_2, %falseResult_3 = cond_br %43, %42 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i8>
    %trueResult_4, %falseResult_5 = cond_br %43, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %44 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i16>
    %result_6, %index_7 = control_merge [%falseResult_5]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %44, %arg2 : <i16>, <>
  }
}

