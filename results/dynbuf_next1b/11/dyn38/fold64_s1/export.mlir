module {
  handshake.func @fold64(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["v", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [5 : ui32]}>, resNames = ["out0", "end"]} {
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
    %13:3 = fork [3] %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i8>
    %14 = extui %13#2 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i8> to <i10>
    %15 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i10} : <>, <i10>
    %16 = trunci %13#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i8> to <i2>
    %17 = constant %20#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -1 : i2} : <>, <i2>
    %18:3 = fork [3] %trueResult_2 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20:2 = fork [2] %19 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i10>
    %23 = andi %16, %17 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %24 = constant %20#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 3 : i10} : <>, <i10>
    %25 = cmpi ult, %22, %24 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i10>
    %26:6 = fork [6] %25 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %27 = constant %18#0 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %26#4, %27 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %28 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i64>
    %trueResult_8, %falseResult_9 = cond_br %26#1, %trueResult {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %29 = constant %18#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = -62129658859368977 : i57} : <>, <i57>
    %trueResult_10, %falseResult_11 = cond_br %26#3, %29 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i57>
    sink %falseResult_11 {handshake.name = "sink5"} : <i57>
    %30 = extui %trueResult_10 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i57> to <i64>
    %trueResult_12, %falseResult_13 = cond_br %26#5, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i2>
    %trueResult_14, %falseResult_15 = cond_br %26#2, %18#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %26#0, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i8>
    sink %trueResult_16 {handshake.name = "sink6"} : <i8>
    %31 = extui %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i8> to <i9>
    %32:2 = fork [2] %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i2>
    %33 = extui %32#0 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i2> to <i9>
    %34:3 = fork [3] %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %35 = subi %31, %33 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i9>
    %36 = constant %34#0 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = false} : <>, <i1>
    %37 = extui %36 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %38 = constant %34#1 {handshake.bb = 2 : ui32, handshake.name = "constant28", value = -62129658859368977 : i57} : <>, <i57>
    %39 = extui %38 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i57> to <i64>
    %40 = mux %53#2 [%37, %trueResult_18] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %53#3 [%falseResult_9, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i64>
    %43:5 = fork [5] %42 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i64>
    %44 = mux %53#4 [%39, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i64>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %47 = mux %53#1 [%32#1, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i2>, <i2>] to <i2>
    %48 = mux %53#0 [%35, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i9>, <i9>] to <i9>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i9>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i9>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i9>
    %52 = extsi %51#1 {handshake.bb = 3 : ui32, handshake.name = "extsi0"} : <i9> to <i32>
    %result, %index = control_merge [%34#2, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:5 = fork [5] %index {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 11 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 3 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 7 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %65 = shli %46#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %66 = xori %43#4, %65 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i64>
    %67 = addi %46#0, %66 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i64>
    %69 = cmpi ult, %68#2, %43#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i64>
    %70 = shrui %43#2, %61#3 {handshake.bb = 3 : ui32, handshake.name = "shrui0"} : <i64>
    %71 = addi %68#1, %70 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i64>
    %72 = select %69[%71, %68#0] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %73:2 = fork [2] %72 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %74 = shrui %43#1, %58#3 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i64>
    %75 = xori %43#0, %74 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i64>
    %76:5 = fork [5] %75 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i64>
    %77 = shli %73#1, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %78 = xori %76#4, %77 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i64>
    %79 = addi %73#0, %78 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i64>
    %80:3 = fork [3] %79 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i64>
    %81 = cmpi ult, %80#2, %76#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i64>
    %82 = shrui %76#2, %61#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i64>
    %83 = addi %80#1, %82 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i64>
    %84 = select %81[%83, %80#0] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i64>
    %86 = shrui %76#1, %58#2 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i64>
    %87 = xori %76#0, %86 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i64>
    %88:5 = fork [5] %87 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i64>
    %89 = shli %85#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %90 = xori %88#4, %89 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i64>
    %91 = addi %85#0, %90 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i64>
    %92:3 = fork [3] %91 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i64>
    %93 = cmpi ult, %92#2, %88#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i64>
    %94 = shrui %88#2, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i64>
    %95 = addi %92#1, %94 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i64>
    %96 = select %93[%95, %92#0] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i64>
    %98 = shrui %88#1, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shrui5"} : <i64>
    %99 = xori %88#0, %98 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i64>
    %100:5 = fork [5] %99 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i64>
    %101 = shli %97#1, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %102 = xori %100#4, %101 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i64>
    %103 = addi %97#0, %102 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i64>
    %104:3 = fork [3] %103 {handshake.bb = 3 : ui32, handshake.name = "fork26"} : <i64>
    %105 = cmpi ult, %104#2, %100#3 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i64>
    %106 = shrui %100#2, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shrui6"} : <i64>
    %107 = addi %104#1, %106 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i64>
    %108 = select %105[%107, %104#0] {handshake.bb = 3 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %109 = shrui %100#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shrui7"} : <i64>
    %110 = xori %100#0, %109 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i64>
    %111 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %112 = addi %111, %55 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork27"} : <i32>
    %115 = cmpi ne, %114#1, %52 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %116:6 = fork [6] %115 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %116#5, %114#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink8"} : <i32>
    %117 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %trueResult_20, %falseResult_21 = cond_br %116#4, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i64>
    %118 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %trueResult_22, %falseResult_23 = cond_br %116#3, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i64>
    %119:2 = fork [2] %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i64>
    %120 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i2>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i2>
    %trueResult_24, %falseResult_25 = cond_br %116#1, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i2>
    %trueResult_26, %falseResult_27 = cond_br %116#0, %51#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i9>
    sink %falseResult_27 {handshake.name = "sink9"} : <i9>
    %122 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_28, %falseResult_29 = cond_br %116#2, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %123 = mux %128#1 [%28, %119#1] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i64>, <i64>] to <i64>
    %124 = mux %128#2 [%trueResult_8, %falseResult_21] {handshake.bb = 4 : ui32, handshake.name = "mux6"} : <i1>, [<i64>, <i64>] to <i64>
    %125 = mux %128#3 [%30, %119#0] {handshake.bb = 4 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %126 = mux %128#0 [%trueResult_12, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i2>, <i2>] to <i2>
    %127:2 = fork [2] %126 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i2>
    %result_30, %index_31 = control_merge [%trueResult_14, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %128:4 = fork [4] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %129:3 = fork [3] %result_30 {handshake.bb = 4 : ui32, handshake.name = "fork32"} : <>
    %130 = constant %129#0 {handshake.bb = 4 : ui32, handshake.name = "constant29", value = 0 : i2} : <>, <i2>
    %131 = cmpi ne, %127#1, %130 {handshake.bb = 4 : ui32, handshake.name = "cmpi7"} : <i2>
    %132:6 = fork [6] %131 {handshake.bb = 4 : ui32, handshake.name = "fork33"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %132#1, %124 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <i64>
    sink %falseResult_33 {handshake.name = "sink10"} : <i64>
    %trueResult_34, %falseResult_35 = cond_br %132#2, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i64>
    sink %falseResult_35 {handshake.name = "sink11"} : <i64>
    %133 = constant %129#1 {handshake.bb = 4 : ui32, handshake.name = "constant30", value = false} : <>, <i1>
    %trueResult_36, %falseResult_37 = cond_br %132#5, %133 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_37 {handshake.name = "sink12"} : <i1>
    %134 = extui %trueResult_36 {handshake.bb = 4 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %trueResult_38, %falseResult_39 = cond_br %132#0, %127#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i2>
    sink %falseResult_39 {handshake.name = "sink13"} : <i2>
    %trueResult_40, %falseResult_41 = cond_br %132#3, %129#2 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %132#4, %123 {handshake.bb = 4 : ui32, handshake.name = "cond_br26"} : <i1>, <i64>
    sink %trueResult_42 {handshake.name = "sink14"} : <i64>
    %135 = mux %149#1 [%trueResult_32, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer11"} : <i64>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer12"} : <i64>
    %138:5 = fork [5] %137 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i64>
    %139 = mux %149#2 [%trueResult_34, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer13"} : <i64>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer14"} : <i64>
    %142:2 = fork [2] %141 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %143 = mux %149#3 [%134, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %149#0 [%trueResult_38, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i2>, <i2>] to <i2>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer16"} : <i2>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer17"} : <i2>
    %147:2 = fork [2] %146 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i2>
    %148 = extui %147#1 {handshake.bb = 5 : ui32, handshake.name = "extui9"} : <i2> to <i32>
    %result_44, %index_45 = control_merge [%trueResult_40, %trueResult_54]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %149:4 = fork [4] %index_45 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i1>
    %150 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %151 = constant %150 {handshake.bb = 5 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %152 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %153 = constant %152 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 11 : i64} : <>, <i64>
    %154 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %155 = constant %154 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 3 : i64} : <>, <i64>
    %156 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %157 = constant %156 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 7 : i64} : <>, <i64>
    %158 = shli %142#1, %157 {handshake.bb = 5 : ui32, handshake.name = "shli4"} : <i64>
    %159 = xori %138#4, %158 {handshake.bb = 5 : ui32, handshake.name = "xori8"} : <i64>
    %160 = addi %142#0, %159 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i64>
    %161:3 = fork [3] %160 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %162 = cmpi ult, %161#2, %138#3 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i64>
    %163 = shrui %138#2, %155 {handshake.bb = 5 : ui32, handshake.name = "shrui8"} : <i64>
    %164 = addi %161#1, %163 {handshake.bb = 5 : ui32, handshake.name = "addi11"} : <i64>
    %165 = select %162[%164, %161#0] {handshake.bb = 5 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %166 = shrui %138#1, %153 {handshake.bb = 5 : ui32, handshake.name = "shrui9"} : <i64>
    %167 = xori %138#0, %166 {handshake.bb = 5 : ui32, handshake.name = "xori9"} : <i64>
    %168 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer15"} : <i32>
    %169 = addi %168, %151 {handshake.bb = 5 : ui32, handshake.name = "addi12"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer19"} : <i32>
    %171:2 = fork [2] %170 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i32>
    %172 = cmpi ne, %171#1, %148 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %173:5 = fork [5] %172 {handshake.bb = 5 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_46, %falseResult_47 = cond_br %173#4, %167 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i64>
    sink %falseResult_47 {handshake.name = "sink15"} : <i64>
    %trueResult_48, %falseResult_49 = cond_br %173#3, %165 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i64>
    %trueResult_50, %falseResult_51 = cond_br %173#2, %171#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink16"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %173#0, %147#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i2>
    sink %falseResult_53 {handshake.name = "sink17"} : <i2>
    %174 = buffer %result_44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_54, %falseResult_55 = cond_br %173#1, %174 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %175 = mux %index_57 [%12, %falseResult_43, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i2>, [<i64>, <i64>, <i64>] to <i64>
    %176:2 = fork [2] %175 {handshake.bb = 6 : ui32, handshake.name = "fork41"} : <i64>
    %result_56, %index_57 = control_merge [%falseResult_3, %falseResult_41, %falseResult_55]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>, <>] to <>, <i2>
    sink %result_56 {handshake.name = "sink18"} : <>
    %177 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %178 = constant %177 {handshake.bb = 6 : ui32, handshake.name = "constant27", value = 32 : i64} : <>, <i64>
    %179 = shrui %176#1, %178 {handshake.bb = 6 : ui32, handshake.name = "shrui10"} : <i64>
    %180 = xori %176#0, %179 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i64>
    %181 = trunci %180 {handshake.bb = 6 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %181, %0#1 : <i32>, <>
  }
}

