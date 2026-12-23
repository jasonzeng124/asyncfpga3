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
    %21 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %27:12 = fork [12] %26 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %29:4 = fork [4] %28 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %31:4 = fork [4] %30 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %34:12 = fork [12] %33 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %35 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %37 = shli %36, %34#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %38 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %39 = trunci %38 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %40 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %41 = andi %39, %40 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %42 = extui %41 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %43 = ori %37, %42 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %44:3 = fork [3] %43 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %45 = shli %9#1, %34#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %47 = trunci %46#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %48 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %49 = shli %15#1, %27#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %50:2 = fork [2] %49 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %51 = shli %15#0, %34#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %52 = ori %51, %27#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %53:2 = fork [2] %52 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %54 = cmpi ult, %44#2, %53#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %55:2 = fork [2] %54 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %56 = subi %44#1, %53#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %57 = ori %50#1, %27#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %58 = select %55#1[%44#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %59 = select %55#0[%50#0, %57] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %60:2 = fork [2] %59 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %61 = shli %58, %34#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %62 = shrui %47, %48 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %63 = trunci %62 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %64 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %65 = andi %63, %64 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %66 = extui %65 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %67 = ori %61, %66 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %46#1, %34#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %71 = trunci %70#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %72 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %73 = shli %60#1, %27#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %74:2 = fork [2] %73 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %75 = shli %60#0, %34#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %76 = ori %75, %27#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %77:2 = fork [2] %76 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %78 = cmpi ult, %68#2, %77#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %80 = subi %68#1, %77#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %81 = ori %74#1, %27#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %82 = select %79#1[%68#0, %80] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %83 = select %79#0[%74#0, %81] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %84:2 = fork [2] %83 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %85 = shli %82, %34#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %86 = shrui %71, %72 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %87 = trunci %86 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %88 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %89 = andi %87, %88 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %90 = extui %89 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %91 = ori %85, %90 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %92:3 = fork [3] %91 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %93 = shli %70#1, %34#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %94:2 = fork [2] %93 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %95 = trunci %94#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %96 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %97 = shli %84#1, %27#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %98:2 = fork [2] %97 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %99 = shli %84#0, %34#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %100 = ori %99, %27#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %101:2 = fork [2] %100 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %102 = cmpi ult, %92#2, %101#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %103:2 = fork [2] %102 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %104 = subi %92#1, %101#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %105 = ori %98#1, %27#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %106 = select %103#1[%92#0, %104] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %107 = select %103#0[%98#0, %105] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %108:2 = fork [2] %107 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %109 = shli %106, %34#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %110 = shrui %95, %96 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %111 = trunci %110 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %112 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %113 = andi %111, %112 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %114 = extui %113 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %115 = ori %109, %114 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %116:3 = fork [3] %115 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %117 = shli %94#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %118 = shli %108#1, %27#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %119:2 = fork [2] %118 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %120 = shli %108#0, %34#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %121 = ori %120, %27#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %122:2 = fork [2] %121 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %123 = cmpi ult, %116#2, %122#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %125 = subi %116#1, %122#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %126 = ori %119#1, %27#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %127 = select %124#1[%116#0, %125] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %128 = select %124#0[%119#0, %126] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %129 = addi %20, %21 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %130:2 = fork [2] %129 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %131 = trunci %130#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %132 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %133 = cmpi ult, %130#1, %132 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %134:5 = fork [5] %133 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %134#1, %117 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %134#2, %128 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %trueResult_2, %falseResult_3 = cond_br %134#3, %127 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %134#0, %131 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %135 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <>
    %trueResult_6, %falseResult_7 = cond_br %134#4, %136 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %137 = buffer %falseResult_1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i64>
    %139:2 = fork [2] %138 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %140 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %141 = constant %140 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %142 = shrui %139#1, %141 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %143 = xori %139#0, %142 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %144, %0#2 : <i32>, <>
  }
}

