module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = mux %19#1 [%arg0, %trueResult] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %28#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %19#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = mux %12 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = mux %19#3 [%3#1, %trueResult_2] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %16 = mux %19#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = extui %16 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %18 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %24:12 = fork [12] %23 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26:4 = fork [4] %25 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %28:4 = fork [4] %27 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %31:12 = fork [12] %30 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %32 = buffer %15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %34 = shli %33, %31#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %35 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %36 = trunci %35 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %37 = constant %26#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %38 = andi %36, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %39 = extui %38 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %40 = ori %34, %39 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %41:3 = fork [3] %40 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %42 = shli %9#1, %31#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %43:2 = fork [2] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %44 = trunci %43#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %45 = constant %28#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %46 = shli %14#1, %24#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %48 = shli %14#0, %31#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %49 = ori %48, %24#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %51 = cmpi ult, %41#2, %50#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %53 = subi %41#1, %50#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %54 = ori %47#1, %24#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %55 = select %52#1[%41#0, %53] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %56 = select %52#0[%47#0, %54] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %58 = shli %55, %31#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %59 = shrui %44, %45 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %60 = trunci %59 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %61 = constant %26#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %62 = andi %60, %61 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %63 = extui %62 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %64 = ori %58, %63 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %65:3 = fork [3] %64 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %66 = shli %43#1, %31#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %67:2 = fork [2] %66 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %68 = trunci %67#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %69 = constant %28#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %70 = shli %57#1, %24#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %72 = shli %57#0, %31#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %73 = ori %72, %24#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %75 = cmpi ult, %65#2, %74#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %77 = subi %65#1, %74#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %78 = ori %71#1, %24#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %79 = select %76#1[%65#0, %77] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %80 = select %76#0[%71#0, %78] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %82:2 = fork [2] %81 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %83 = shli %79, %31#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %84 = shrui %68, %69 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %85 = trunci %84 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %86 = constant %26#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %87 = andi %85, %86 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %88 = extui %87 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %89 = ori %83, %88 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %91:3 = fork [3] %90 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %92 = shli %67#1, %31#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %94 = trunci %93#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %95 = constant %28#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %96 = shli %82#1, %24#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %97:2 = fork [2] %96 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %98 = shli %82#0, %31#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %99 = ori %98, %24#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %101 = cmpi ult, %91#2, %100#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %102:2 = fork [2] %101 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %103 = subi %91#1, %100#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %104 = ori %97#1, %24#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %105 = select %102#1[%91#0, %103] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %106 = select %102#0[%97#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %109 = buffer %105, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %110 = shli %109, %31#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %111 = shrui %94, %95 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %112 = trunci %111 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %113 = constant %26#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %114 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i2>
    %115 = andi %114, %113 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %116 = extui %115 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %117 = ori %110, %116 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %118:3 = fork [3] %117 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %119 = shli %93#1, %31#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %120 = shli %108#1, %24#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %122 = shli %108#0, %31#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %123 = ori %122, %24#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %125 = cmpi ult, %118#2, %124#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %127 = subi %118#1, %124#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %128 = ori %121#1, %24#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %129 = select %126#1[%118#0, %127] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %130 = select %126#0[%121#0, %128] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %131 = addi %17, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %132:2 = fork [2] %131 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %133 = trunci %132#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %134 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %135 = cmpi ult, %132#1, %134 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i1>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i1>
    %138:5 = fork [5] %137 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %138#1, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %139 = buffer %130, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %141 = buffer %138#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %141, %140 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %138#3, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %142 = buffer %133, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i5>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_4, %falseResult_5 = cond_br %138#0, %143 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %144 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %138#4, %145 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %146:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %147 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %148 = constant %147 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %149 = shrui %146#1, %148 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %150 = xori %146#0, %149 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %151 = trunci %150 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %151, %0#2 : <i32>, <>
  }
}

