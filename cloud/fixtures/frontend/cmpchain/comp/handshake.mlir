module {
  handshake.func @cmpchain(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "y", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 999999 : i32} : <>, <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source2"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 256 : i32} : <>, <i32>
    %6 = source {handshake.bb = 0 : ui32, handshake.name = "source3"} : <>
    %7 = constant %6 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 1610612736 : i32} : <>, <i32>
    %8 = source {handshake.bb = 0 : ui32, handshake.name = "source4"} : <>
    %9 = constant %8 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = 1879048192 : i32} : <>, <i32>
    %10 = source {handshake.bb = 0 : ui32, handshake.name = "source5"} : <>
    %11 = constant %10 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = 1342177280 : i32} : <>, <i32>
    %12 = source {handshake.bb = 0 : ui32, handshake.name = "source6"} : <>
    %13 = constant %12 {handshake.bb = 0 : ui32, handshake.name = "constant6", value = 1073741824 : i32} : <>, <i32>
    %14 = source {handshake.bb = 0 : ui32, handshake.name = "source7"} : <>
    %15 = constant %14 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = 805306368 : i32} : <>, <i32>
    %16 = source {handshake.bb = 0 : ui32, handshake.name = "source8"} : <>
    %17 = constant %16 {handshake.bb = 0 : ui32, handshake.name = "constant8", value = 536870912 : i32} : <>, <i32>
    %18 = source {handshake.bb = 0 : ui32, handshake.name = "source9"} : <>
    %19 = constant %18 {handshake.bb = 0 : ui32, handshake.name = "constant9", value = 268435456 : i32} : <>, <i32>
    %20 = cmpi eq, %arg0, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %21 = andi %arg0, %arg1 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i32>
    %22 = cmpi sgt, %21, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i32>
    %23 = cmpi slt, %arg0, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cmpi2"} : <i32>
    %24 = cmpi ugt, %arg0, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cmpi3"} : <i32>
    %25 = cmpi sgt, %arg0, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi4"} : <i32>
    %26 = cmpi ult, %arg0, %5 {handshake.bb = 0 : ui32, handshake.name = "cmpi5"} : <i32>
    %27 = select %26[%7, %9] {handshake.bb = 0 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %28 = select %25[%11, %27] {handshake.bb = 0 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %29 = select %24[%13, %28] {handshake.bb = 0 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %30 = select %23[%15, %29] {handshake.bb = 0 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %31 = select %22[%30, %17] {handshake.bb = 0 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %32 = select %20[%19, %31] {handshake.bb = 0 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %33 = subi %arg0, %arg1 {handshake.bb = 0 : ui32, handshake.name = "subi0"} : <i32>
    %34 = xori %32, %33 {handshake.bb = 0 : ui32, handshake.name = "xori0"} : <i32>
    end {handshake.bb = 0 : ui32, handshake.name = "end0"} %34, %arg2 : <i32>, <>
  }
}

