module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %22#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %22#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %22#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %22#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i5>
    %20 = extui %19 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %21 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29:2 = fork [2] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31:2 = fork [2] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %34:6 = fork [6] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %35 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %37 = shli %36, %34#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = ori %37, %42 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %45 = shli %9#1, %34#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = shli %15#1, %27#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %51 = shli %15#0, %34#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %52 = ori %51, %27#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %44#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %44#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %50#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%44#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = select %55#0[%50#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %61 = shli %58, %34#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %62 = shrui %47, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %63 = trunci %62 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %64 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %65 = andi %63, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %66 = extui %65 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %67 = ori %61, %66 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %46#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %70 = shli %60#1, %27#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %72 = shli %60#0, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %73 = ori %72, %27#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %75 = cmpi ult, %68#2, %74#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %77 = subi %68#1, %74#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %78 = ori %71#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %79 = select %76#1[%68#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %80 = select %76#0[%71#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %81 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %82:2 = fork [2] %81 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %83 = trunci %82#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %84 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %85 = cmpi ult, %82#1, %84 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %86:5 = fork [5] %85 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %86#1, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %86#2, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %86#3, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %86#0, %83 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %87 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %86#4, %88 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %89 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %94 = shrui %91#1, %93 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %95 = xori %91#0, %94 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %96, %0#2 : <i32>, <>
  }
}

