module {
  func.func @collatz64(%arg0: i64 {handshake.arg_name = "n"}) -> i32 {
    %c1_i64 = arith.constant {handshake.name = "constant0"} 1 : i64
    %c0_i32 = arith.constant {handshake.name = "constant1"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c1_i64 {handshake.name = "cmpi0"} : i64
    cf.cond_br %0, ^bb2(%c0_i32 : i32), ^bb1(%arg0, %c0_i32 : i64, i32) {handshake.name = "cond_br0"}
  ^bb1(%1: i64, %2: i32):  // 2 preds: ^bb0, ^bb1
    %true = arith.constant {handshake.name = "constant9"} true
    %c1_i32 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c0_i64 = arith.constant {handshake.name = "constant11"} 0 : i64
    %c1_i64_0 = arith.constant {handshake.name = "constant12"} 1 : i64
    %c2_i32 = arith.constant {handshake.name = "constant13"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant14"} 3 : i32
    %c4_i32 = arith.constant {handshake.name = "constant15"} 4 : i32
    %3 = arith.andi %1, %c1_i64_0 {handshake.name = "andi0"} : i64
    %4 = arith.cmpi eq, %3, %c0_i64 {handshake.name = "cmpi1"} : i64
    %5 = arith.shrsi %1, %c1_i64_0 {handshake.name = "shrsi0"} : i64
    %6 = arith.shli %1, %c1_i64_0 {handshake.name = "shli0"} : i64
    %7 = arith.addi %1, %6 {handshake.name = "addi3"} : i64
    %8 = arith.addi %7, %c1_i64_0 {handshake.name = "addi0"} : i64
    %9 = arith.select %4, %5, %8 {handshake.name = "select0"} : i64
    %10 = arith.addi %2, %c1_i32 {handshake.name = "addi1"} : i32
    %11 = arith.cmpi eq, %9, %c1_i64_0 {handshake.name = "cmpi2"} : i64
    %12 = arith.andi %9, %c1_i64_0 {handshake.name = "andi1"} : i64
    %13 = arith.cmpi eq, %12, %c0_i64 {handshake.name = "cmpi3"} : i64
    %14 = arith.shrsi %9, %c1_i64_0 {handshake.name = "shrsi1"} : i64
    %15 = arith.shli %9, %c1_i64_0 {handshake.name = "shli1"} : i64
    %16 = arith.addi %9, %15 {handshake.name = "addi5"} : i64
    %17 = arith.addi %16, %c1_i64_0 {handshake.name = "addi2"} : i64
    %18 = arith.select %13, %14, %17 {handshake.name = "select1"} : i64
    %19 = arith.addi %2, %c2_i32 {handshake.name = "addi7"} : i32
    %20 = arith.cmpi eq, %18, %c1_i64_0 {handshake.name = "cmpi4"} : i64
    %21 = arith.select %11, %9, %18 {handshake.name = "select2"} : i64
    %22 = arith.select %11, %10, %19 {handshake.name = "select3"} : i32
    %23 = arith.cmpi ne, %9, %c1_i64_0 {handshake.name = "cmpi9"} : i64
    %24 = arith.andi %23, %20 {handshake.name = "andi4"} : i1
    %25 = arith.ori %11, %24 {handshake.name = "ori0"} : i1
    %26 = arith.andi %18, %c1_i64_0 {handshake.name = "andi2"} : i64
    %27 = arith.cmpi eq, %26, %c0_i64 {handshake.name = "cmpi5"} : i64
    %28 = arith.shrsi %18, %c1_i64_0 {handshake.name = "shrsi2"} : i64
    %29 = arith.shli %18, %c1_i64_0 {handshake.name = "shli2"} : i64
    %30 = arith.addi %18, %29 {handshake.name = "addi8"} : i64
    %31 = arith.addi %30, %c1_i64_0 {handshake.name = "addi4"} : i64
    %32 = arith.select %27, %28, %31 {handshake.name = "select5"} : i64
    %33 = arith.addi %2, %c3_i32 {handshake.name = "addi9"} : i32
    %34 = arith.cmpi eq, %32, %c1_i64_0 {handshake.name = "cmpi6"} : i64
    %35 = arith.select %25, %21, %32 {handshake.name = "select6"} : i64
    %36 = arith.select %25, %22, %33 {handshake.name = "select7"} : i32
    %37 = arith.xori %25, %true {handshake.name = "xori0"} : i1
    %38 = arith.andi %37, %34 {handshake.name = "andi5"} : i1
    %39 = arith.ori %25, %38 {handshake.name = "ori1"} : i1
    %40 = arith.andi %32, %c1_i64_0 {handshake.name = "andi3"} : i64
    %41 = arith.cmpi eq, %40, %c0_i64 {handshake.name = "cmpi7"} : i64
    %42 = arith.shrsi %32, %c1_i64_0 {handshake.name = "shrsi3"} : i64
    %43 = arith.shli %32, %c1_i64_0 {handshake.name = "shli3"} : i64
    %44 = arith.addi %32, %43 {handshake.name = "addi10"} : i64
    %45 = arith.addi %44, %c1_i64_0 {handshake.name = "addi6"} : i64
    %46 = arith.select %41, %42, %45 {handshake.name = "select9"} : i64
    %47 = arith.addi %2, %c4_i32 {handshake.name = "addi11"} : i32
    %48 = arith.cmpi eq, %46, %c1_i64_0 {handshake.name = "cmpi8"} : i64
    %49 = arith.select %39, %35, %46 {handshake.name = "select10"} : i64
    %50 = arith.select %39, %36, %47 {handshake.name = "select11"} : i32
    %51 = arith.xori %39, %true {handshake.name = "xori1"} : i1
    %52 = arith.andi %51, %48 {handshake.name = "andi6"} : i1
    %53 = arith.ori %39, %52 {handshake.name = "ori2"} : i1
    cf.cond_br %53, ^bb2(%50 : i32), ^bb1(%49, %50 : i64, i32) {handshake.name = "cond_br1"}
  ^bb2(%54: i32):  // 2 preds: ^bb0, ^bb1
    return {handshake.name = "return0"} %54 : i32
  }
}

