module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %20#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %9 = trunci %8#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %10 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %11 = mux %20#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %14 = mux %20#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %15 = mux %20#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i5>
    %18 = extui %17 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %19 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %25:12 = fork [12] %24 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %27:4 = fork [4] %26 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %32:12 = fork [12] %31 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %33 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %34 = shli %33, %32#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %35 = shrui %9, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %37 = constant %27#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %40 = ori %34, %39 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = shli %8#1, %32#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %44 = trunci %43#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %45 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %46 = shli %13#1, %25#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %48 = shli %13#0, %32#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %49 = ori %48, %25#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %51 = cmpi ult, %41#2, %50#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %53 = subi %41#1, %50#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %54 = ori %47#1, %25#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %55 = select %52#1[%41#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %56 = select %52#0[%47#0, %54] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %58 = shli %55, %32#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %59 = shrui %44, %45 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %60 = trunci %59 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %61 = constant %27#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %62 = andi %60, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %63 = extui %62 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %64 = ori %58, %63 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %66 = shli %43#1, %32#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %69 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %70 = shli %57#1, %25#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %72 = shli %57#0, %32#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %73 = ori %72, %25#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %75 = cmpi ult, %65#2, %74#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %77 = subi %65#1, %74#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %78 = ori %71#1, %25#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %79 = select %76#1[%65#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %80 = select %76#0[%71#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %82 = shli %79, %32#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %83 = shrui %68, %69 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %84 = trunci %83 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %85 = constant %27#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %86 = andi %84, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %87 = extui %86 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %88 = ori %82, %87 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %89:3 = fork [3] %88 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %90 = shli %67#1, %32#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %92 = trunci %91#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %93 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %94 = shli %81#1, %25#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %96 = shli %81#0, %32#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %97 = ori %96, %25#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %99 = cmpi ult, %89#2, %98#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %101 = subi %89#1, %98#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %102 = ori %95#1, %25#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %103 = select %100#1[%89#0, %101] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %104 = select %100#0[%95#0, %102] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %105:2 = fork [2] %104 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %106 = shli %103, %32#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %107 = shrui %92, %93 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %108 = trunci %107 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %109 = constant %27#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %110 = andi %108, %109 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %111 = extui %110 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %112 = ori %106, %111 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %114 = shli %91#1, %32#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %115 = shli %105#1, %25#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %117 = shli %105#0, %32#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %118 = ori %117, %25#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %120 = cmpi ult, %113#2, %119#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %122 = subi %113#1, %119#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %123 = ori %116#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %124 = select %121#1[%113#0, %122] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %125 = select %121#0[%116#0, %123] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %126 = addi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %128 = trunci %127#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %129 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %130 = cmpi ult, %127#1, %129 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %131:5 = fork [5] %130 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %132 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %trueResult, %falseResult = cond_br %131#1, %132 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %133 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %131#2, %133 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %134 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_2, %falseResult_3 = cond_br %131#3, %134 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %131#0, %128 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %135 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %131#4, %135 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %136:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %137 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %138 = constant %137 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %139 = shrui %136#1, %138 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %140 = xori %136#0, %139 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %141, %0#2 : <i32>, <>
  }
}

