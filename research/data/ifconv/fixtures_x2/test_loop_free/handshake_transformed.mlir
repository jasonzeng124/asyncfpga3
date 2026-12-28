module {
  handshake.func @test_loop_free(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.channel<i32>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "c", "d", "start"], resNames = ["out0", "end"]} {
    %0:2 = fork [2] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <i32>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2:3 = fork [3] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i32>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %4 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %5:2 = fork [2] %4 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %6 = cmpi sgt, %2#2, %5#1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %7 = addi %1#1, %arg2 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %8 = addi %7, %0#1 {handshake.bb = 0 : ui32, handshake.name = "addi1"} : <i32>
    %9 = cmpi slt, %1#0, %5#0 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i32>
    %10 = addi %2#1, %0#0 {handshake.bb = 0 : ui32, handshake.name = "addi2"} : <i32>
    %11 = select %9[%10, %2#0] {handshake.bb = 0 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %12 = select %6[%8, %11] {handshake.bb = 0 : ui32, handshake.name = "select1"} : <i1>, <i32>
    end {handshake.bb = 0 : ui32, handshake.name = "end0"} %12, %arg4 : <i32>, <>
  }
}

