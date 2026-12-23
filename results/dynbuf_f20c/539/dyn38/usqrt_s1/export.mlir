module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 2.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %19#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = mux %19#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = mux %19#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %19#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %18 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %24:6 = fork [6] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26:2 = fork [2] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28:2 = fork [2] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %31:6 = fork [6] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %32 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %33 = shli %32, %31#5 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %34 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %35 = trunci %34 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %36 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %37 = andi %35, %36 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i2>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %40 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %41 = ori %40, %39 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %42:3 = fork [3] %41 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %43 = shli %8#1, %31#4 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %44:2 = fork [2] %43 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %45 = trunci %44#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %46 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %47 = shli %13#1, %24#5 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %49 = shli %13#0, %31#3 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %50 = ori %49, %24#4 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %53 = buffer %42#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %54 = cmpi ult, %53, %52#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %57 = subi %56, %52#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %58 = ori %48#1, %24#3 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %59 = buffer %42#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %60 = buffer %55#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %61 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %62 = select %60[%59, %61] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %63 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i64>
    %64 = select %55#0[%48#0, %63] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %67 = buffer %31#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %68 = shli %62, %67 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %69 = shrui %45, %46 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %70 = trunci %69 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %71 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %72 = andi %70, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %73 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i2>
    %74 = extui %73 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %75 = ori %68, %74 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %76 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i64>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %78 = shli %44#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %79 = buffer %24#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %80 = shli %66#1, %79 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %82 = buffer %31#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %83 = shli %66#0, %82 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %84 = buffer %24#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %85 = ori %83, %84 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %88 = cmpi ult, %77#2, %87#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %89:2 = fork [2] %88 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %90 = subi %77#1, %87#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %91 = buffer %24#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %92 = ori %81#1, %91 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %93 = buffer %89#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %94 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i64>
    %95 = select %93[%77#0, %94] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %96 = buffer %92, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i64>
    %97 = select %89#0[%81#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %98 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i6>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i6>
    %101 = buffer %100#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i6>
    %102 = trunci %101 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i6> to <i5>
    %103 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = -32 : i6} : <>, <i6>
    %104 = cmpi ult, %100#1, %103 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i6>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %106:5 = fork [5] %105 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %107 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i64>
    %trueResult, %falseResult = cond_br %106#1, %107 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %108 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %106#2, %108 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %106#3, %95 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %106#0, %102 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %109 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %trueResult_6, %falseResult_7 = cond_br %106#4, %109 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %110:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i64>
    %111 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %112 = constant %111 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %113 = shrui %110#1, %112 {handshake.bb = 2 : ui32, handshake.name = "shrui2"} : <i64>
    %114 = xori %110#0, %113 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %115, %0#2 : <i32>, <>
  }
}

