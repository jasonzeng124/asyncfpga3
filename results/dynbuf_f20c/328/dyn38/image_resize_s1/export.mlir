module {
  handshake.func @image_resize(%arg0: memref<900xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "c", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg0 : memref<900xi32>] %arg2 (%52, %addressResult, %addressResult_2, %dataResult_3, %addressResult_4, %addressResult_6, %dataResult_7) %falseResult_23 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %3 = mux %8#0 [%2, %trueResult_18] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %7 = mux %8#1 [%arg1, %trueResult_20] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_22]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %12 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %14 = mux %49#0 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %16:4 = fork [4] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = buffer %16#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %18 = buffer %17, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %19 = extui %18 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i5> to <i10>
    %20 = buffer %16#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %21 = buffer %20, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i5> to <i10>
    %23 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i5> to <i6>
    %24 = constant %54 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i6} : <>, <i6>
    %25 = buffer %16#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %26 = extui %25 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %27 = constant %55 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %28 = buffer %49#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i1>
    %29 = mux %28 [%13, %trueResult_8] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %32:3 = fork [3] %31 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %33 = buffer %49#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i1>
    %34 = mux %33 [%6#2, %trueResult_10] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %49#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i1>
    %36 = mux %35 [%6#0, %trueResult_12] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %40 = extui %39#1 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %41:8 = fork [8] %40 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i64>
    %42 = buffer %49#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i1>
    %43 = mux %42 [%6#1, %trueResult_14] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %46:2 = fork [2] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i32>
    %47 = extui %46#1 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %48:8 = fork [8] %47 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i64>
    %result_0, %index_1 = control_merge [%9#1, %trueResult_16]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %49:5 = fork [5] %index_1 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i1>
    %50 = buffer %result_0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <>
    %51:2 = fork [2] %50 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <>
    %52 = constant %51#0 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %54 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %55 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %56 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %59 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i64>
    %62 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %65 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i64>
    %68 = shli %41#0, %67#3 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %69 = trunci %68 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %70 = shli %41#1, %64#3 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %71 = trunci %70 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %73 = shli %41#2, %61#3 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %74 = trunci %73 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %75 = shli %41#3, %58#3 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %76 = trunci %75 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %78 = buffer %72, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %79 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %80 = addi %78, %79 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %81 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %82 = addi %81, %19 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%82] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %83 = buffer %32#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %84 = subi %83, %dataResult {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %85 = shli %48#0, %67#2 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %86 = trunci %85 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %87 = shli %48#1, %64#2 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %88 = trunci %87 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %90 = shli %48#2, %61#2 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %92 = shli %48#3, %58#2 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %95 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %96 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %97 = addi %95, %96 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %99 = addi %98, %22 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_2, %dataResult_3 = store[%99] %84 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %100 = addi %26, %27 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i6>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i6>
    %102:2 = fork [2] %101 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i6>
    %103 = extui %102#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i6> to <i10>
    %104 = buffer %102#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i6>
    %105 = extui %104 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i6> to <i10>
    %106 = shli %41#4, %67#1 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %108 = shli %41#5, %64#1 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %111 = shli %41#6, %61#1 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %113 = shli %41#7, %58#1 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %114 = trunci %113 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %115 = addi %112, %114 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %116 = buffer %110, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %117 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %118 = addi %116, %117 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %120 = addi %119, %103 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_4, %dataResult_5 = load[%120] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %121 = buffer %32#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %122 = subi %121, %dataResult_5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %123 = shli %48#4, %67#0 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %125 = shli %48#5, %64#0 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %128 = shli %48#6, %61#0 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %129 = trunci %128 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %130 = shli %48#7, %58#0 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %132 = addi %129, %131 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %133 = buffer %127, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %134 = buffer %132, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i10>
    %135 = addi %133, %134 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i10>
    %137 = addi %136, %105 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_6, %dataResult_7 = store[%137] %122 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %138 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i6>
    %139 = addi %138, %24 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i6>
    %140:2 = fork [2] %139 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i6>
    %141 = buffer %140#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer40"} : <i6>
    %142 = trunci %141 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i6> to <i5>
    %143 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %144 = buffer %140#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer41"} : <i6>
    %145 = cmpi ult, %144, %143 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %146:6 = fork [6] %145 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %146#0, %142 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %147 = buffer %146#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %147, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %148 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %149 = buffer %148, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %146#2, %149 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %146#5, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_13 {handshake.name = "sink1"} : <i32>
    %trueResult_14, %falseResult_15 = cond_br %146#4, %46#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_15 {handshake.name = "sink2"} : <i32>
    %150 = buffer %146#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %150, %51#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %151 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %152 = constant %151 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 30 : i32} : <>, <i32>
    %153 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %154 = constant %153 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %155 = buffer %falseResult_11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %156 = addi %155, %154 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %157 = buffer %156, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i32>
    %158:2 = fork [2] %157 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %159 = cmpi ne, %158#1, %152 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %160:3 = fork [3] %159 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_18, %falseResult_19 = cond_br %160#2, %158#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_19 {handshake.name = "sink4"} : <i32>
    %trueResult_20, %falseResult_21 = cond_br %160#1, %falseResult_9 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %160#0, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

