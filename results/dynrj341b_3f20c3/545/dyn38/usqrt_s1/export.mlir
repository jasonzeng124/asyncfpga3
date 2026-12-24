module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %21#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %30#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %21#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = mux %21#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %21#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %20 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %21:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %26:12 = fork [12] %25 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %30:4 = fork [4] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %32 = constant %31 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %33:12 = fork [12] %32 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %34 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %36 = shli %35, %33#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %37 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %39 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %36, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = shli %9#1, %33#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %46 = trunci %45#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %47 = constant %30#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %48 = shli %15#1, %26#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = shli %15#0, %33#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %51 = ori %50, %26#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %53 = cmpi ult, %43#2, %52#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %55 = subi %43#1, %52#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %56 = ori %49#1, %26#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %57 = select %54#1[%43#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = select %54#0[%49#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %60 = shli %57, %33#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %61 = shrui %46, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %63 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %64 = andi %62, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %65 = extui %64 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %66 = ori %60, %65 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %67:3 = fork [3] %66 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %68 = shli %45#1, %33#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %70 = trunci %69#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %71 = constant %30#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %72 = shli %59#1, %26#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %73:2 = fork [2] %72 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %74 = shli %59#0, %33#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %75 = ori %74, %26#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %77 = cmpi ult, %67#2, %76#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %79 = subi %67#1, %76#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %80 = ori %73#1, %26#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %81 = select %78#1[%67#0, %79] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %82 = select %78#0[%73#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %83:2 = fork [2] %82 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %84 = shli %81, %33#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %85 = shrui %70, %71 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %86 = trunci %85 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %87 = constant %28#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %88 = andi %86, %87 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %89 = extui %88 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %90 = ori %84, %89 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %92 = shli %69#1, %33#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %94 = trunci %93#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %95 = constant %30#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %96 = shli %83#1, %26#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %98 = shli %83#0, %33#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %99 = ori %98, %26#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %101 = cmpi ult, %91#2, %100#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %103 = subi %91#1, %100#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %104 = ori %97#1, %26#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %105 = select %102#1[%91#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %106 = select %102#0[%97#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %107:2 = fork [2] %106 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %108 = shli %105, %33#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %109 = shrui %94, %95 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %110 = trunci %109 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %111 = constant %28#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %112 = andi %110, %111 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %113 = extui %112 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %114 = ori %108, %113 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %116:3 = fork [3] %115 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %117 = shli %93#1, %33#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %118 = shli %107#1, %26#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %120:2 = fork [2] %119 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %121 = shli %107#0, %33#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %122 = ori %121, %26#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %125 = cmpi ult, %116#2, %124#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %127 = subi %116#1, %124#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %128 = buffer %26#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %129 = ori %120#1, %128 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %130 = select %126#1[%116#0, %127] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %131 = select %126#0[%120#0, %129] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %132 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i6>
    %133 = addi %132, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %134:2 = fork [2] %133 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %135 = trunci %134#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %136 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %137 = cmpi ult, %134#1, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %138:5 = fork [5] %137 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %139 = buffer %117, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %trueResult, %falseResult = cond_br %138#1, %139 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %138#2, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %138#3, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %138#0, %135 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %140 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %trueResult_6, %falseResult_7 = cond_br %138#4, %140 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %141:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %142 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %143 = constant %142 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %144 = shrui %141#1, %143 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %145 = xori %141#0, %144 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %146, %0#2 : <i32>, <>
  }
}

