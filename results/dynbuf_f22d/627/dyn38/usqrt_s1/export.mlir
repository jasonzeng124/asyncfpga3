module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %8 = mux %26#1 [%arg0, %7] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %35#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %14 = mux %26#2 [%3#0, %13] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %16 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %18 = mux %26#3 [%3#1, %17] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %19 = buffer %trueResult_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i5>
    %21 = mux %26#0 [%5, %20] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %22 = extui %21 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %23 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %24 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %result, %index = control_merge [%0#3, %25]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %26:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %31:12 = fork [12] %30 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %33:4 = fork [4] %32 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %34 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %38:12 = fork [12] %37 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %39 = shli %18, %38#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %40 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %41 = trunci %40 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %42 = constant %33#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %43 = andi %41, %42 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %44 = extui %43 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %45 = ori %39, %44 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %46:3 = fork [3] %45 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %47 = shli %9#1, %38#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %48:2 = fork [2] %47 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %49 = trunci %48#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %50 = constant %35#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %51 = shli %15#1, %31#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %53 = shli %15#0, %38#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %54 = ori %53, %31#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %56 = cmpi ult, %46#2, %55#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %57:2 = fork [2] %56 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %58 = subi %46#1, %55#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %59 = ori %52#1, %31#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %60 = select %57#1[%46#0, %58] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %61 = select %57#0[%52#0, %59] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %63 = shli %60, %38#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %64 = shrui %49, %50 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %65 = trunci %64 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %66 = constant %33#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %67 = andi %65, %66 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %68 = extui %67 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %69 = ori %63, %68 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %71 = shli %48#1, %38#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %72:2 = fork [2] %71 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %73 = trunci %72#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %74 = constant %35#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %75 = shli %62#1, %31#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %77 = shli %62#0, %38#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %78 = ori %77, %31#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %80 = cmpi ult, %70#2, %79#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %82 = subi %70#1, %79#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %83 = ori %76#1, %31#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %84 = select %81#1[%70#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %85 = select %81#0[%76#0, %83] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %86:2 = fork [2] %85 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %87 = shli %84, %38#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %88 = shrui %73, %74 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %89 = trunci %88 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %90 = constant %33#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %91 = andi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %92 = extui %91 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %93 = ori %87, %92 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %95 = shli %72#1, %38#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %96:2 = fork [2] %95 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %97 = trunci %96#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %98 = constant %35#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %99 = shli %86#1, %31#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %101 = shli %86#0, %38#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %102 = ori %101, %31#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %104 = cmpi ult, %94#2, %103#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %105:2 = fork [2] %104 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %106 = subi %94#1, %103#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %107 = ori %100#1, %31#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %108 = select %105#1[%94#0, %106] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %109 = select %105#0[%100#0, %107] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %110:2 = fork [2] %109 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %111 = shli %108, %38#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %112 = shrui %97, %98 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %113 = trunci %112 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %114 = constant %33#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %115 = andi %113, %114 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %116 = extui %115 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %117 = ori %111, %116 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %118:3 = fork [3] %117 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %119 = shli %96#1, %38#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %120 = shli %110#1, %31#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %121:2 = fork [2] %120 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %122 = shli %110#0, %38#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %123 = ori %122, %31#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %125 = cmpi ult, %118#2, %124#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %126:2 = fork [2] %125 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %127 = subi %118#1, %124#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %128 = ori %121#1, %31#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %129 = select %126#1[%118#0, %127] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %130 = select %126#0[%121#0, %128] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %131 = addi %22, %23 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %132:2 = fork [2] %131 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %133 = trunci %132#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %134 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %135 = cmpi ult, %132#1, %134 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %136:5 = fork [5] %135 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %136#1, %119 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %136#2, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %136#3, %129 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %136#0, %133 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %136#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %137:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %138 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %139 = constant %138 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %140 = shrui %137#1, %139 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %141 = xori %137#0, %140 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %142, %0#2 : <i32>, <>
  }
}

