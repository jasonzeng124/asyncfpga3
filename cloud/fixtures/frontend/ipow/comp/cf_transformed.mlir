module {
  func.func @ipow(%arg0: i32 {handshake.arg_name = "b"}, %arg1: i32 {handshake.arg_name = "e"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %c1_i32 = arith.constant {handshake.name = "constant1"} 1 : i32
    %0 = arith.cmpi sgt, %arg1, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb1(%arg0, %arg1, %c1_i32 : i32, i32, i32), ^bb2(%c1_i32 : i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i32, %2: i32, %3: i32):  // 2 preds: ^bb0, ^bb1
    %c1_i32_0 = arith.constant {handshake.name = "constant2"} 1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant3"} 0 : i32
    %4 = arith.andi %2, %c1_i32_0 {handshake.name = "andi0"} : i32
    %5 = arith.cmpi eq, %4, %c0_i32_1 {handshake.name = "cmpi1"} : i32
    %6 = arith.muli %3, %1 {handshake.name = "muli0"} : i32
    %7 = arith.select %5, %3, %6 {handshake.name = "select0"} : i32
    %8 = arith.muli %1, %1 {handshake.name = "muli1"} : i32
    %9 = arith.shrsi %2, %c1_i32_0 {handshake.name = "shrsi0"} : i32
    %10 = arith.cmpi sgt, %9, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    %11 = arith.andi %9, %c1_i32_0 {handshake.name = "andi1"} : i32
    %12 = arith.cmpi eq, %11, %c0_i32_1 {handshake.name = "cmpi3"} : i32
    %13 = arith.muli %7, %8 {handshake.name = "muli2"} : i32
    %14 = arith.select %12, %7, %13 {handshake.name = "select1"} : i32
    %15 = arith.muli %8, %8 {handshake.name = "muli3"} : i32
    %16 = arith.shrsi %9, %c1_i32_0 {handshake.name = "shrsi1"} : i32
    %17 = arith.cmpi sgt, %16, %c0_i32_1 {handshake.name = "cmpi4"} : i32
    %18 = arith.select %10, %14, %7 {handshake.name = "select2"} : i32
    %19 = arith.select %10, %15, %8 {handshake.name = "select3"} : i32
    %20 = arith.select %10, %16, %9 {handshake.name = "select4"} : i32
    %21 = arith.andi %10, %17 {handshake.name = "andi4"} : i1
    %22 = arith.andi %16, %c1_i32_0 {handshake.name = "andi2"} : i32
    %23 = arith.cmpi eq, %22, %c0_i32_1 {handshake.name = "cmpi5"} : i32
    %24 = arith.muli %14, %15 {handshake.name = "muli4"} : i32
    %25 = arith.select %23, %14, %24 {handshake.name = "select6"} : i32
    %26 = arith.muli %15, %15 {handshake.name = "muli5"} : i32
    %27 = arith.shrsi %16, %c1_i32_0 {handshake.name = "shrsi2"} : i32
    %28 = arith.cmpi sgt, %27, %c0_i32_1 {handshake.name = "cmpi6"} : i32
    %29 = arith.select %21, %25, %18 {handshake.name = "select7"} : i32
    %30 = arith.select %21, %26, %19 {handshake.name = "select8"} : i32
    %31 = arith.select %21, %27, %20 {handshake.name = "select9"} : i32
    %32 = arith.andi %21, %28 {handshake.name = "andi5"} : i1
    %33 = arith.andi %27, %c1_i32_0 {handshake.name = "andi3"} : i32
    %34 = arith.cmpi eq, %33, %c0_i32_1 {handshake.name = "cmpi7"} : i32
    %35 = arith.muli %25, %26 {handshake.name = "muli6"} : i32
    %36 = arith.select %34, %25, %35 {handshake.name = "select11"} : i32
    %37 = arith.muli %26, %26 {handshake.name = "muli7"} : i32
    %38 = arith.shrsi %27, %c1_i32_0 {handshake.name = "shrsi3"} : i32
    %39 = arith.cmpi sgt, %38, %c0_i32_1 {handshake.name = "cmpi8"} : i32
    %40 = arith.select %32, %36, %29 {handshake.name = "select12"} : i32
    %41 = arith.select %32, %37, %30 {handshake.name = "select13"} : i32
    %42 = arith.select %32, %38, %31 {handshake.name = "select14"} : i32
    %43 = arith.andi %32, %39 {handshake.name = "andi6"} : i1
    cf.cond_br %43, ^bb1(%41, %42, %40 : i32, i32, i32), ^bb2(%40 : i32) {handshake.name = "cond_br1"}
  ^bb2(%44: i32):  // 2 preds: ^bb0, ^bb1
    return {handshake.name = "return0"} %44 : i32
  }
}

