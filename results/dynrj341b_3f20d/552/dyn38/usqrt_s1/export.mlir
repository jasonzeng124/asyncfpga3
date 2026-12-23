module {
  handshake.func @usqrt(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 0.33333332999999998 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i64>
    %3:2 = fork [2] %2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i64>
    %4 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %5 = extui %4 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i5>
    %6 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i64>
    %7 = mux %22#1 [%arg0, %6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i64>, <i64>] to <i64>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i64>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i64>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i64> to <i32>
    %11 = constant %31#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = 30 : i32} : <>, <i32>
    %12 = mux %22#2 [%3#0, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i64>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i64>
    %15 = buffer %trueResult_2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i64>
    %16 = mux %22#3 [%3#1, %15] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i64>, <i64>] to <i64>
    %17 = mux %22#0 [%5, %trueResult_4] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i5>
    %19 = extui %18 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i5> to <i6>
    %20 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = 4 : i6} : <>, <i6>
    %21 = buffer %trueResult_6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <>
    %result, %index = control_merge [%0#3, %21]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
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
    %35 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %36 = shli %35, %34#11 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i64>
    %37 = shrui %10, %11 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %38 = trunci %37 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %39 = constant %29#0 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = -1 : i2} : <>, <i2>
    %40 = andi %38, %39 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i2>
    %41 = extui %40 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i2> to <i64>
    %42 = ori %36, %41 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %44 = shli %9#1, %34#10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i64>
    %45:2 = fork [2] %44 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i64>
    %46 = trunci %45#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i64> to <i32>
    %47 = constant %31#1 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 30 : i32} : <>, <i32>
    %48 = shli %14#1, %27#11 {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i64>
    %49:2 = fork [2] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = shli %14#0, %34#9 {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i64>
    %51 = ori %50, %27#10 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i64>
    %52:2 = fork [2] %51 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i64>
    %53 = cmpi ult, %43#2, %52#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i64>
    %54:2 = fork [2] %53 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %55 = subi %43#1, %52#0 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i64>
    %56 = ori %49#1, %27#9 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i64>
    %57 = select %54#1[%43#0, %55] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i64>
    %58 = select %54#0[%49#0, %56] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i64>
    %60 = shli %57, %34#8 {handshake.bb = 1 : ui32, handshake.name = "shli4"} : <i64>
    %61 = shrui %46, %47 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %62 = trunci %61 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i2>
    %63 = constant %29#1 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = -1 : i2} : <>, <i2>
    %64 = andi %62, %63 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i2>
    %65 = extui %64 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i2> to <i64>
    %66 = ori %60, %65 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i64>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i64>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %45#1, %34#7 {handshake.bb = 1 : ui32, handshake.name = "shli5"} : <i64>
    %70:2 = fork [2] %69 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i64>
    %71 = trunci %70#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i64> to <i32>
    %72 = constant %31#2 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 30 : i32} : <>, <i32>
    %73 = shli %59#1, %27#8 {handshake.bb = 1 : ui32, handshake.name = "shli6"} : <i64>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i64>
    %75:2 = fork [2] %74 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %76 = shli %59#0, %34#6 {handshake.bb = 1 : ui32, handshake.name = "shli7"} : <i64>
    %77 = ori %76, %27#7 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i64>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i64>
    %79:2 = fork [2] %78 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i64>
    %80 = cmpi ult, %68#2, %79#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %81:2 = fork [2] %80 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %82 = subi %68#1, %79#0 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i64>
    %83 = buffer %27#6, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i64>
    %84 = ori %75#1, %83 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i64>
    %85 = select %81#1[%68#0, %82] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i64>
    %86 = select %81#0[%75#0, %84] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i64>
    %88 = buffer %34#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i64>
    %89 = shli %85, %88 {handshake.bb = 1 : ui32, handshake.name = "shli8"} : <i64>
    %90 = shrui %71, %72 {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i32>
    %91 = trunci %90 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i2>
    %92 = constant %29#2 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %93 = andi %91, %92 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i2>
    %94 = buffer %93, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i2>
    %95 = extui %94 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i2> to <i64>
    %96 = ori %89, %95 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i64>
    %97:3 = fork [3] %96 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %98 = shli %70#1, %34#4 {handshake.bb = 1 : ui32, handshake.name = "shli9"} : <i64>
    %99:2 = fork [2] %98 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i64>
    %100 = trunci %99#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i64> to <i32>
    %101 = constant %31#3 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %102 = buffer %27#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i64>
    %103 = shli %87#1, %102 {handshake.bb = 1 : ui32, handshake.name = "shli10"} : <i64>
    %104:2 = fork [2] %103 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %105 = buffer %34#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i64>
    %106 = shli %87#0, %105 {handshake.bb = 1 : ui32, handshake.name = "shli11"} : <i64>
    %107 = buffer %27#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i64>
    %108 = ori %106, %107 {handshake.bb = 1 : ui32, handshake.name = "ori7"} : <i64>
    %109:2 = fork [2] %108 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i64>
    %110 = cmpi ult, %97#2, %109#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %111:2 = fork [2] %110 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %112 = subi %97#1, %109#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i64>
    %113 = buffer %27#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <i64>
    %114 = ori %104#1, %113 {handshake.bb = 1 : ui32, handshake.name = "ori8"} : <i64>
    %115 = select %111#1[%97#0, %112] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %116 = select %111#0[%104#0, %114] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i64>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i64>
    %118:2 = fork [2] %117 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i64>
    %119 = buffer %34#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i64>
    %120 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i64>
    %121 = shli %120, %119 {handshake.bb = 1 : ui32, handshake.name = "shli12"} : <i64>
    %122 = shrui %100, %101 {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i32>
    %123 = trunci %122 {handshake.bb = 1 : ui32, handshake.name = "trunci8"} : <i32> to <i2>
    %124 = constant %29#3 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %125 = andi %123, %124 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i2>
    %126 = buffer %125, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i2>
    %127 = extui %126 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i2> to <i64>
    %128 = ori %121, %127 {handshake.bb = 1 : ui32, handshake.name = "ori9"} : <i64>
    %129:3 = fork [3] %128 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i64>
    %130 = shli %99#1, %34#1 {handshake.bb = 1 : ui32, handshake.name = "shli13"} : <i64>
    %131 = buffer %27#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <i64>
    %132 = shli %118#1, %131 {handshake.bb = 1 : ui32, handshake.name = "shli14"} : <i64>
    %133:2 = fork [2] %132 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i64>
    %134 = buffer %34#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i64>
    %135 = shli %118#0, %134 {handshake.bb = 1 : ui32, handshake.name = "shli15"} : <i64>
    %136 = buffer %27#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i64>
    %137 = ori %135, %136 {handshake.bb = 1 : ui32, handshake.name = "ori10"} : <i64>
    %138:2 = fork [2] %137 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i64>
    %139 = cmpi ult, %129#2, %138#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %140:2 = fork [2] %139 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %141 = subi %129#1, %138#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i64>
    %142 = buffer %27#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i64>
    %143 = ori %133#1, %142 {handshake.bb = 1 : ui32, handshake.name = "ori11"} : <i64>
    %144 = select %140#1[%129#0, %141] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i64>
    %145 = buffer %140#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i1>
    %146 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i64>
    %147 = select %145[%133#0, %146] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %148 = addi %19, %20 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i6>
    %149:2 = fork [2] %148 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i6>
    %150 = trunci %149#0 {handshake.bb = 1 : ui32, handshake.name = "trunci9"} : <i6> to <i5>
    %151 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = -32 : i6} : <>, <i6>
    %152 = cmpi ult, %149#1, %151 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i6>
    %153:5 = fork [5] %152 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i1>
    %trueResult, %falseResult = cond_br %153#1, %130 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i64>
    sink %falseResult {handshake.name = "sink0"} : <i64>
    %154 = buffer %153#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %154, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i64>
    %155 = buffer %153#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %trueResult_2, %falseResult_3 = cond_br %155, %144 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <i64>
    sink %falseResult_3 {handshake.name = "sink1"} : <i64>
    %156 = buffer %150, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i5>
    %157 = buffer %153#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %157, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i5>
    sink %falseResult_5 {handshake.name = "sink2"} : <i5>
    %trueResult_6, %falseResult_7 = cond_br %153#4, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    sink %falseResult_7 {handshake.name = "sink3"} : <>
    %158:2 = fork [2] %falseResult_1 {handshake.bb = 2 : ui32, handshake.name = "fork33"} : <i64>
    %159 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %160 = constant %159 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 32 : i64} : <>, <i64>
    %161 = shrui %158#1, %160 {handshake.bb = 2 : ui32, handshake.name = "shrui4"} : <i64>
    %162 = xori %158#0, %161 {handshake.bb = 2 : ui32, handshake.name = "xori0"} : <i64>
    %163 = trunci %162 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %163, %0#2 : <i32>, <>
  }
}

