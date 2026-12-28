module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br1"} : <i64>
    %2 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %3 = br %2 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %4 = extui %3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %5:2 = fork [2] %4 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %6 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %7 = br %6 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %8 = extui %7 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %9 = br %0#3 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %10 = mux %20#1 [%1, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %12 = trunci %11#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %13 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %14 = mux %20#2 [%5#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %20#3 [%5#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %20#0 [%8, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%9, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:6 = fork [6] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:6 = fork [6] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = shli %16, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %34 = shrui %12, %13 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %36 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %38 = extui %37 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %39 = ori %33, %38 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %40:3 = fork [3] %39 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %41 = shli %11#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %43 = trunci %42#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %44 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %45 = shli %15#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %47 = shli %15#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %48 = ori %47, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %50 = cmpi ult, %40#2, %49#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %52 = subi %40#1, %49#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %53 = ori %46#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %54 = select %51#1[%40#0, %52] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %55 = select %51#0[%46#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %57 = shli %54, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %58 = shrui %43, %44 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %59 = trunci %58 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %60 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %61 = andi %59, %60 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %62 = extui %61 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %63 = ori %57, %62 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %65 = shli %42#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %66 = shli %56#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %68 = shli %56#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %69 = ori %68, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %71 = cmpi ult, %64#2, %70#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %73 = subi %64#1, %70#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %74 = ori %67#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %75 = select %72#1[%64#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %76 = select %72#0[%67#0, %74] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %77 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %79 = trunci %78#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %80 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %81 = cmpi ult, %78#1, %80 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %82:5 = fork [5] %81 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %82#1, %65 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %82#2, %76 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %82#3, %75 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %82#0, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %82#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %83 = merge %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i64>
    %84:2 = fork [2] %83 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %87 = shrui %84#1, %86 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %88 = xori %84#0, %87 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %89, %0#2 : <i32>, <>
  }
}

