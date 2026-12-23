module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %20#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %20#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %20#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %20#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %33 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %35 = shli %34, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %36 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %37 = trunci %36 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %38 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %39 = andi %37, %38 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %40 = extui %39 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %41 = ori %35, %40 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %43 = shli %9#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %45 = trunci %44#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %46 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %47 = shli %15#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %49 = shli %15#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %50 = ori %49, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %52 = cmpi ult, %42#2, %51#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i1>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %55 = subi %42#1, %51#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %56 = ori %48#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %57 = select %54#1[%42#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = select %54#0[%48#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %60 = shli %57, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %61 = shrui %45, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %63 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %64 = andi %62, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %65 = extui %64 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %66 = ori %60, %65 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %44#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %70 = shli %59#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %72 = shli %59#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %73 = ori %72, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %75 = cmpi ult, %68#2, %74#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %77 = subi %68#1, %74#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %78 = ori %71#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %79 = select %76#1[%68#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %80 = select %76#0[%71#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %81 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i6>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i6>
    %83 = addi %82, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %85 = trunci %84#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %86 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %87 = cmpi ult, %84#1, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %88:5 = fork [5] %87 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %88#1, %69 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %88#2, %80 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %88#3, %79 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %88#0, %85 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %89 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %88#4, %90 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %91:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %92 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %93 = constant %92 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %94 = shrui %91#1, %93 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %95 = xori %91#0, %94 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %96, %0#2 : <i32>, <>
  }
}

