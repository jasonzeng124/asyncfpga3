module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %4 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i64> to <i8>
    %5 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = -1 : i8} : <>, <i8>
    %6 = andi %4, %5 {handshake.bb = 0 : ui32, handshake.name = "andi0"} : <i8>
    %7:2 = fork [2] %6 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %8 = constant %3 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 0 : i8} : <>, <i8>
    %9 = cmpi ugt, %7#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %10:4 = fork [4] %9 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %trueResult, %falseResult = cond_br %10#1, %1#1 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %10#0, %7#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i8>
    sink %falseResult_1 {handshake.name = "sink1"} : <i8>
    %trueResult_2, %falseResult_3 = cond_br %10#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %11 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant5", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_4, %falseResult_5 = cond_br %10#3, %11 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i57>
    sink %trueResult_4 {handshake.name = "sink2"} : <i57>
    %12 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i57> to <i64>
    %13 = buffer %trueResult_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i8>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i8>
    %15:3 = fork [3] %14 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %16 = extui %15#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %17 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %18 = trunci %15#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %19 = constant %24#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %20 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %22:3 = fork [3] %21 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %26 = addi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %27 = andi %18, %19 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %28 = constant %24#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %29 = cmpi ult, %26, %28 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %30:6 = fork [6] %29 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %31 = constant %22#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %30#4, %31 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %32 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %33 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %trueResult_8, %falseResult_9 = cond_br %30#1, %34 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %35 = constant %22#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %30#3, %35 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %36 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %30#5, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %30#2, %22#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %30#0, %15#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %37 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i8>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i8>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %40 = buffer %falseResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i2>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i2>
    %42:2 = fork [2] %41 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %43 = extui %42#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %44 = buffer %falseResult_15, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %46:3 = fork [3] %45 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %47 = subi %39, %43 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %48 = constant %46#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %50 = buffer %falseResult_9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i64>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i64>
    %52 = constant %46#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %53 = extui %52 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %54 = mux %69#2 [%49, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = mux %69#3 [%51, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i64>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i64>
    %58:5 = fork [5] %57 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %59 = mux %69#4 [%53, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i64>
    %61 = buffer %60, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %63 = mux %69#1 [%42#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %64 = mux %69#0 [%47, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i9>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i9>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %68 = extsi %67#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%46#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %69:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %74:4 = fork [4] %73 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %77:4 = fork [4] %76 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %80:4 = fork [4] %79 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %81 = shli %62#1, %80#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %82 = xori %58#4, %81 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %83 = addi %62#0, %82 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %84:3 = fork [3] %83 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %85 = cmpi ult, %84#2, %58#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %86 = shrui %58#2, %77#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %87 = addi %84#1, %86 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %88 = select %85[%87, %84#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %90 = shrui %58#1, %74#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %91 = xori %58#0, %90 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %92:5 = fork [5] %91 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %93 = shli %89#1, %80#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %94 = xori %92#4, %93 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %95 = addi %89#0, %94 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %96:3 = fork [3] %95 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %97 = cmpi ult, %96#2, %92#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %98 = shrui %92#2, %77#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %99 = addi %96#1, %98 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %100 = select %97[%99, %96#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %101:2 = fork [2] %100 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %102 = shrui %92#1, %74#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %103 = xori %92#0, %102 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %104:5 = fork [5] %103 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %105 = shli %101#1, %80#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %106 = xori %104#4, %105 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %107 = addi %101#0, %106 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %108:3 = fork [3] %107 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %109 = cmpi ult, %108#2, %104#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %110 = shrui %104#2, %77#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %111 = addi %108#1, %110 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %112 = select %109[%111, %108#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %113:2 = fork [2] %112 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %114 = shrui %104#1, %74#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %115 = xori %104#0, %114 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %116:5 = fork [5] %115 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %117 = shli %113#1, %80#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %118 = xori %116#4, %117 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %119 = addi %113#0, %118 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %120:3 = fork [3] %119 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %121 = cmpi ult, %120#2, %116#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %122 = shrui %116#2, %77#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %123 = addi %120#1, %122 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %124 = select %121[%123, %120#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %125 = shrui %116#1, %74#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %126 = xori %116#0, %125 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %127 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %129 = addi %128, %71 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %130:2 = fork [2] %129 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %131 = cmpi ne, %130#1, %68 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %132:6 = fork [6] %131 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %132#5, %130#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %132#4, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %trueResult_22, %falseResult_23 = cond_br %132#3, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %133:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %134 = buffer %63, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i2>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %132#1, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %132#0, %67#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %136 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <>
    %trueResult_28, %falseResult_29 = cond_br %132#2, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %138 = mux %145#1 [%32, %133#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %139 = mux %145#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %140 = mux %145#3 [%36, %133#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %141 = mux %145#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i2>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i2>
    %144:2 = fork [2] %143 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %145:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %146 = buffer %result_30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <>
    %148:3 = fork [3] %147 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %149 = constant %148#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %150 = cmpi ne, %144#1, %149 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %151:6 = fork [6] %150 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %152 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer28"} : <i64>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer29"} : <i64>
    %trueResult_32, %falseResult_33 = cond_br %151#1, %153 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %154 = buffer %140, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i64>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %151#2, %155 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %156 = constant %148#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %151#5, %156 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %157 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %151#0, %144#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %151#3, %148#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %158 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer26"} : <i64>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer27"} : <i64>
    %trueResult_42, %falseResult_43 = cond_br %151#4, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %160 = mux %174#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer36"} : <i64>
    %162 = buffer %161, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer37"} : <i64>
    %163:5 = fork [5] %162 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %164 = mux %174#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %165 = buffer %164, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer38"} : <i64>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer39"} : <i64>
    %167:2 = fork [2] %166 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %168 = mux %174#3 [%157, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %169 = mux %174#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i2>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i2>
    %172:2 = fork [2] %171 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %173 = extui %172#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %174:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %176 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %177 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %178 = constant %177 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %179 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %180 = constant %179 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %182 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %183 = shli %167#1, %182 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %184 = xori %163#4, %183 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %185 = addi %167#0, %184 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %186:3 = fork [3] %185 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %187 = cmpi ult, %186#2, %163#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %188 = shrui %163#2, %180 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %189 = addi %186#1, %188 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %190 = select %187[%189, %186#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %191 = shrui %163#1, %178 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %192 = xori %163#0, %191 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %193 = buffer %168, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer40"} : <i32>
    %194 = buffer %193, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer41"} : <i32>
    %195 = addi %194, %176 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %196:2 = fork [2] %195 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %197 = cmpi ne, %196#1, %173 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %198:5 = fork [5] %197 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %198#4, %192 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %198#3, %190 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %198#2, %196#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %198#0, %172#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %199 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %200 = buffer %199, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_54, %falseResult_55 = cond_br %198#1, %200 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %201 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <i64>
    %203 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <i64>
    %204:2 = fork [2] %203 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    %205 = buffer %result_56, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer48"} : <>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer49"} : <>
    sink %206 {handshake.name = "sink18"} : <>
    %207 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %208 = constant %207 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %209 = shrui %204#1, %208 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %210 = xori %204#0, %209 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %211 = trunci %210 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %211, %0#1 : <i32>, <>
  }
}

