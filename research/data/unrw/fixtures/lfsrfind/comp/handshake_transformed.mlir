module {
  handshake.func @lfsrfind(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["seed", "key", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = trunci %arg0 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i16>
    %2 = constant %6#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i16} : <>, <i16>
    %3 = trunci %arg1 {handshake.bb = 0 : ui32, handshake.name = "trunci1"} : <i32> to <i16>
    %4 = constant %6#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = -1 : i16} : <>, <i16>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %6:2 = fork [2] %5 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <>
    %7 = andi %1, %2 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i16>
    %8 = andi %3, %4 {handshake.bb = 0 : ui32, handshake.name = "andi1"} : <i16>
    %9 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %10 = br %9 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i1>
    %11 = extui %10 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %12 = br %7 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i16>
    %13 = extui %12 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i16> to <i32>
    %14 = br %8 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i16>
    %15 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %16 = mux %26#1 [%11, %falseResult_3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17:3 = fork [3] %16 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %18 = mux %26#2 [%13, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %20 = trunci %19#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %21 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = true} : <>, <i1>
    %22 = mux %26#0 [%14, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i16>
    %24 = extui %23#1 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i16> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%15, %falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 256 : i32} : <>, <i32>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %33:2 = fork [2] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <>
    %36 = constant %35#2 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %37:3 = fork [3] %36 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %38 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <>
    %40 = cmpi eq, %19#2, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %42 = shrui %19#1, %37#2 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = andi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %44 = constant %39#0 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %45 = cmpi eq, %43, %44 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %46 = constant %39#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 0 : i16} : <>, <i16>
    %47 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -19456 : i16} : <>, <i16>
    %48 = select %45[%46, %47] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i16>
    %49 = extui %48 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i16> to <i32>
    %50 = xori %42, %49 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %52 = trunci %51#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %53 = constant %35#1 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = true} : <>, <i1>
    %54 = addi %17#2, %37#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %55 = cmpi eq, %51#2, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %57 = shrui %51#1, %37#0 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %58 = andi %52, %53 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %59 = constant %39#2 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %60 = cmpi eq, %58, %59 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %61 = constant %39#3 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 0 : i16} : <>, <i16>
    %62 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -19456 : i16} : <>, <i16>
    %63 = select %60[%61, %62] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %64 = extui %63 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i16> to <i32>
    %65 = xori %57, %64 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i32>
    %66 = addi %17#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %68 = cmpi uge, %67#1, %29#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %69 = ori %41#1, %56#1 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %70 = ori %69, %68 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %71:5 = fork [5] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %72 = select %56#0[%54, %29#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %73 = select %41#0[%17#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %trueResult, %falseResult = cond_br %71#4, %73 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %71#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <>
    sink %trueResult_0 {handshake.name = "sink1"} : <>
    %trueResult_2, %falseResult_3 = cond_br %71#2, %67#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink2"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %71#1, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink3"} : <i32>
    %trueResult_6, %falseResult_7 = cond_br %71#0, %23#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i16>
    sink %trueResult_6 {handshake.name = "sink4"} : <i16>
    %74 = merge %trueResult {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %74, %0#1 : <i32>, <>
  }
}

