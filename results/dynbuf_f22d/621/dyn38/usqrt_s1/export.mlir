module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %16#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %8 = trunci %7#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %9 = constant %25#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %10 = mux %16#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %12 = mux %16#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = mux %16#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = extui %13 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %15 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %21:6 = fork [6] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23:2 = fork [2] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %28:6 = fork [6] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %29 = shli %12, %28#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %30 = shrui %8, %9 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %31 = trunci %30 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %32 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %33 = andi %31, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %35 = ori %29, %34 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %37 = shli %7#1, %28#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %40 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %41 = shli %11#1, %21#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %43 = shli %11#0, %28#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %44 = ori %43, %21#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %46 = cmpi ult, %36#2, %45#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %48 = subi %36#1, %45#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %49 = ori %42#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %50 = select %47#1[%36#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %51 = select %47#0[%42#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %53 = shli %50, %28#2 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %54 = shrui %39, %40 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %55 = trunci %54 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %56 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %57 = andi %55, %56 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %58 = extui %57 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %59 = ori %53, %58 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %61 = shli %38#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %62 = shli %52#1, %21#2 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %63:2 = fork [2] %62 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %64 = shli %52#0, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %65 = ori %64, %21#1 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %67 = cmpi ult, %60#2, %66#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %68:2 = fork [2] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %69 = subi %60#1, %66#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %70 = ori %63#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %71 = select %68#1[%60#0, %69] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %72 = select %68#0[%63#0, %70] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %73 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i6>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i6>
    %75 = addi %74, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %77 = trunci %76#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %78 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %79 = cmpi ult, %76#1, %78 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %80:5 = fork [5] %79 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %81 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult, %falseResult = cond_br %80#1, %82 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %83 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %80#2, %84 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %85 = buffer %71, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_2, %falseResult_3 = cond_br %80#3, %86 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %80#0, %77 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %87 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %trueResult_6, %falseResult_7 = cond_br %80#4, %88 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %89:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %90 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %91 = constant %90 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %92 = shrui %89#1, %91 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %93 = xori %89#0, %92 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %94, %0#2 : <i32>, <>
  }
}

