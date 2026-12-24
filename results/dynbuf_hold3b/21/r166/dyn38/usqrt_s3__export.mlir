module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %8 = mux %25#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %34#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %14 = mux %25#2 [%3#0, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %18 = mux %25#3 [%3#1, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = buffer %trueResult_4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i5>
    %20 = mux %25#0 [%5, %19] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = extui %20 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %22 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %23 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <>
    %24 = buffer %23, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <>
    %result, %index = control_merge [%0#3, %24]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %30:12 = fork [12] %29 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %31 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %32:4 = fork [4] %31 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %33 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %34:4 = fork [4] %33 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %37:12 = fork [12] %36 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %38 = shli %18, %37#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %39 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = trunci %39 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %41 = constant %32#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %42 = andi %40, %41 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %43 = extui %42 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %44 = ori %38, %43 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %45:3 = fork [3] %44 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %46 = shli %9#1, %37#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %48 = trunci %47#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %49 = constant %34#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %50 = shli %15#1, %30#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %51:2 = fork [2] %50 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %52 = shli %15#0, %37#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %53 = ori %52, %30#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %55 = cmpi ult, %45#2, %54#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %56:2 = fork [2] %55 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %57 = subi %45#1, %54#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %58 = ori %51#1, %30#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %59 = select %56#1[%45#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %60 = select %56#0[%51#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %62 = shli %59, %37#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %63 = shrui %48, %49 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %64 = trunci %63 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %65 = constant %32#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %66 = andi %64, %65 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %67 = extui %66 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %68 = ori %62, %67 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %69:3 = fork [3] %68 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %70 = shli %47#1, %37#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %72 = trunci %71#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %73 = constant %34#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %74 = shli %61#1, %30#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %76 = shli %61#0, %37#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %77 = ori %76, %30#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %78:2 = fork [2] %77 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %79 = cmpi ult, %69#2, %78#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %80:2 = fork [2] %79 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %81 = subi %69#1, %78#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %82 = ori %75#1, %30#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %83 = select %80#1[%69#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %84 = select %80#0[%75#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %85:2 = fork [2] %84 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %86 = shli %83, %37#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %87 = shrui %72, %73 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %88 = trunci %87 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %89 = constant %32#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %90 = andi %88, %89 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %91 = extui %90 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %92 = ori %86, %91 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %93:3 = fork [3] %92 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %94 = shli %71#1, %37#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %96 = trunci %95#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %97 = constant %34#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %98 = shli %85#1, %30#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %100 = shli %85#0, %37#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %101 = ori %100, %30#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %103 = cmpi ult, %93#2, %102#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %105 = subi %93#1, %102#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %106 = ori %99#1, %30#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %107 = select %104#1[%93#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %108 = select %104#0[%99#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %111 = shli %107, %37#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %112 = shrui %96, %97 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %113 = trunci %112 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %114 = constant %32#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %115 = andi %113, %114 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %116 = extui %115 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %117 = ori %111, %116 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %119:3 = fork [3] %118 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %120 = shli %95#1, %37#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %121 = shli %110#1, %30#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %122:2 = fork [2] %121 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %123 = shli %110#0, %37#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %124 = ori %123, %30#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %125:2 = fork [2] %124 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %126 = cmpi ult, %119#2, %125#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %127:2 = fork [2] %126 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %128 = subi %119#1, %125#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %129 = ori %122#1, %30#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %130 = select %127#1[%119#0, %128] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %131 = select %127#0[%122#0, %129] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %132 = addi %21, %22 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %133:2 = fork [2] %132 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %134 = trunci %133#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %135 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %136 = cmpi ult, %133#1, %135 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %137:5 = fork [5] %136 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %137#1, %120 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %137#2, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %137#3, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %138 = buffer %134, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i5>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %140 = buffer %137#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i1>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %141, %139 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %137#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %142:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %143 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %144 = constant %143 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %145 = shrui %142#1, %144 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %146 = xori %142#0, %145 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %147, %0#2 : <i32>, <>
  }
}

