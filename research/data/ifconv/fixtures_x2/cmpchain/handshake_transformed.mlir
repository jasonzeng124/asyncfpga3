module {
  handshake.func @cmpchain(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "y", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <i32>
    %1:7 = fork [7] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = -1 : i32} : <>, <i32>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %5 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 999999 : i32} : <>, <i32>
    %6 = source {handshake.bb = 0 : ui32, handshake.name = "source2"} : <>
    %7 = constant %6 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 256 : i32} : <>, <i32>
    %8 = source {handshake.bb = 0 : ui32, handshake.name = "source3"} : <>
    %9 = source {handshake.bb = 0 : ui32, handshake.name = "source4"} : <>
    %10 = source {handshake.bb = 0 : ui32, handshake.name = "source5"} : <>
    %11 = source {handshake.bb = 0 : ui32, handshake.name = "source6"} : <>
    %12 = source {handshake.bb = 0 : ui32, handshake.name = "source7"} : <>
    %13 = source {handshake.bb = 0 : ui32, handshake.name = "source8"} : <>
    %14 = source {handshake.bb = 0 : ui32, handshake.name = "source9"} : <>
    %15 = cmpi eq, %1#6, %0#4 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %16 = andi %1#5, %0#3 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i32>
    %17 = cmpi sgt, %16, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i32>
    %18 = cmpi slt, %1#4, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cmpi2"} : <i32>
    %19 = cmpi ugt, %1#3, %0#1 {handshake.bb = 0 : ui32, handshake.name = "cmpi3"} : <i32>
    %20 = cmpi sgt, %1#2, %5 {handshake.bb = 0 : ui32, handshake.name = "cmpi4"} : <i32>
    %21 = cmpi ult, %1#1, %7 {handshake.bb = 0 : ui32, handshake.name = "cmpi5"} : <i32>
    %22 = constant %8 {handshake.bb = 0 : ui32, handshake.name = "constant10", value = -536870912 : i30} : <>, <i30>
    %23 = constant %9 {handshake.bb = 0 : ui32, handshake.name = "constant11", value = -268435456 : i30} : <>, <i30>
    %24 = select %21[%22, %23] {handshake.bb = 0 : ui32, handshake.name = "select0"} : <i1>, <i30>
    %25 = extsi %24 {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i30> to <i31>
    %26 = constant %10 {handshake.bb = 0 : ui32, handshake.name = "constant12", value = -805306368 : i31} : <>, <i31>
    %27 = select %20[%26, %25] {handshake.bb = 0 : ui32, handshake.name = "select1"} : <i1>, <i31>
    %28 = constant %11 {handshake.bb = 0 : ui32, handshake.name = "constant13", value = -1073741824 : i31} : <>, <i31>
    %29 = select %19[%28, %27] {handshake.bb = 0 : ui32, handshake.name = "select2"} : <i1>, <i31>
    %30 = constant %12 {handshake.bb = 0 : ui32, handshake.name = "constant14", value = 805306368 : i31} : <>, <i31>
    %31 = select %18[%30, %29] {handshake.bb = 0 : ui32, handshake.name = "select3"} : <i1>, <i31>
    %32 = constant %13 {handshake.bb = 0 : ui32, handshake.name = "constant15", value = 536870912 : i31} : <>, <i31>
    %33 = select %17[%31, %32] {handshake.bb = 0 : ui32, handshake.name = "select4"} : <i1>, <i31>
    %34 = constant %14 {handshake.bb = 0 : ui32, handshake.name = "constant16", value = 268435456 : i31} : <>, <i31>
    %35 = select %15[%34, %33] {handshake.bb = 0 : ui32, handshake.name = "select5"} : <i1>, <i31>
    %36 = extui %35 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %37 = subi %1#0, %0#0 {handshake.bb = 0 : ui32, handshake.name = "subi0"} : <i32>
    %38 = xori %36, %37 {handshake.bb = 0 : ui32, handshake.name = "xori0"} : <i32>
    end {handshake.bb = 0 : ui32, handshake.name = "end0"} %38, %arg2 : <i32>, <>
  }
}

