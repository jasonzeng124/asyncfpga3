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
    %15 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %result, %index = control_merge [%0#3, %trueResult_6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %16:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 1 : i64} : <>, <i64>
    %21:12 = fork [12] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i64>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %23:4 = fork [4] %22 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %25:4 = fork [4] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %28:12 = fork [12] %27 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i64>
    %29 = shli %12, %28#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %30 = shrui %8, %9 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %31 = trunci %30 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %32 = constant %23#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %33 = andi %31, %32 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %34 = extui %33 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %35 = ori %29, %34 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %36:3 = fork [3] %35 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %37 = shli %7#1, %28#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %38:2 = fork [2] %37 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %39 = trunci %38#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %40 = constant %25#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %41 = shli %11#1, %21#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %42:2 = fork [2] %41 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %43 = shli %11#0, %28#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %44 = ori %43, %21#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %46 = cmpi ult, %36#2, %45#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %47:2 = fork [2] %46 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %48 = subi %36#1, %45#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %49 = ori %42#1, %21#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %50 = select %47#1[%36#0, %48] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %51 = select %47#0[%42#0, %49] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %53 = shli %50, %28#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %54 = shrui %39, %40 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %55 = trunci %54 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %56 = constant %23#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %57 = andi %55, %56 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %58 = extui %57 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %59 = ori %53, %58 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %60:3 = fork [3] %59 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %61 = shli %38#1, %28#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %62:2 = fork [2] %61 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %63 = trunci %62#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %64 = constant %25#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %65 = shli %52#1, %21#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %67 = shli %52#0, %28#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %68 = ori %67, %21#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %69:2 = fork [2] %68 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %70 = cmpi ult, %60#2, %69#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %71:2 = fork [2] %70 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %72 = subi %60#1, %69#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %73 = ori %66#1, %21#6 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %74 = select %71#1[%60#0, %72] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %75 = select %71#0[%66#0, %73] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %76:2 = fork [2] %75 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %77 = shli %74, %28#5 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %78 = shrui %63, %64 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %79 = trunci %78 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %80 = constant %23#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %81 = andi %79, %80 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %82 = extui %81 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %83 = ori %77, %82 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %84:3 = fork [3] %83 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %85 = shli %62#1, %28#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %86:2 = fork [2] %85 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %87 = trunci %86#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %88 = constant %25#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %89 = shli %76#1, %21#5 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %90:2 = fork [2] %89 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %91 = shli %76#0, %28#3 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %92 = ori %91, %21#4 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %93:2 = fork [2] %92 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %94 = cmpi ult, %84#2, %93#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %95:2 = fork [2] %94 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %96 = subi %84#1, %93#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %97 = ori %90#1, %21#3 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %98 = select %95#1[%84#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %99 = select %95#0[%90#0, %97] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %100:2 = fork [2] %99 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %101 = shli %98, %28#2 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %102 = shrui %87, %88 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %103 = trunci %102 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %104 = constant %23#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %105 = andi %103, %104 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %106 = extui %105 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %107 = ori %101, %106 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %108:3 = fork [3] %107 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %109 = shli %86#1, %28#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %110 = shli %100#1, %21#2 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %112 = shli %100#0, %28#0 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %113 = ori %112, %21#1 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %114:2 = fork [2] %113 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %115 = cmpi ult, %108#2, %114#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %116:2 = fork [2] %115 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %117 = subi %108#1, %114#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %118 = ori %111#1, %21#0 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %119 = select %116#1[%108#0, %117] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %120 = select %116#0[%111#0, %118] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %121 = addi %14, %15 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i6>
    %123 = buffer %122, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i6>
    %124:2 = fork [2] %123 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %125 = trunci %124#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %126 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %127 = cmpi ult, %124#1, %126 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %128:5 = fork [5] %127 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %129 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %trueResult, %falseResult = cond_br %128#1, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %131 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %trueResult_0, %falseResult_1 = cond_br %128#2, %132 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %133 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %trueResult_2, %falseResult_3 = cond_br %128#3, %134 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %trueResult_4, %falseResult_5 = cond_br %128#0, %125 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %135 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <>
    %trueResult_6, %falseResult_7 = cond_br %128#4, %136 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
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

