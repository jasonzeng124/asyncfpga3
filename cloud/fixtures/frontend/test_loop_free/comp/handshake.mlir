module {
  handshake.func @test_loop_free(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.channel<i32>, %arg4: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "c", "d", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi sgt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %3 = addi %arg1, %arg2 {handshake.bb = 0 : ui32, handshake.name = "addi0"} : <i32>
    %4 = addi %3, %arg3 {handshake.bb = 0 : ui32, handshake.name = "addi1"} : <i32>
    %5 = cmpi slt, %arg1, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi1"} : <i32>
    %6 = addi %arg0, %arg3 {handshake.bb = 0 : ui32, handshake.name = "addi2"} : <i32>
    %7 = select %5[%6, %arg0] {handshake.bb = 0 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %8 = select %2[%4, %7] {handshake.bb = 0 : ui32, handshake.name = "select1"} : <i1>, <i32>
    end {handshake.bb = 0 : ui32, handshake.name = "end0"} %8, %arg4 : <i32>, <>
  }
}

