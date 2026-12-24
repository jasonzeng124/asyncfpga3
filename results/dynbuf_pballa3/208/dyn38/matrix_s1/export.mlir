module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 5.000000e-01 : f64, "4" = 2.500000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%132, %addressResult_23, %dataResult_24) %178#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %178#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %178#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %9 = mux %17#3 [%8, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %12 = buffer %17#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i1>
    %13 = mux %12 [%5#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = buffer %17#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i1>
    %15 = mux %14 [%5#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = mux %17#1 [%5#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %17:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %18:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %19 = constant %18#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %20:2 = fork [2] %19 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %21 = extui %20#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %22 = extui %20#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %23 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %24 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %25 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %26 = mux %54#5 [%22, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %28:3 = fork [3] %27 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %29 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %30 = extui %29 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %31 = extui %28#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %32 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %33 = buffer %54#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %34 = mux %33 [%21, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = buffer %54#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %36 = mux %35 [%23, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %37 = mux %54#0 [%24, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %39 = buffer %38, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %41 = buffer %40#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %42 = extui %41 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %43:4 = fork [4] %42 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %44 = mux %54#1 [%25, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %45 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %46 = buffer %54#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i1>
    %47 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i5>
    %48 = mux %46 [%45, %47] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %49 = mux %54#3 [%11#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i5>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i5>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %53 = extui %52#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%18#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %54:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %57 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %58 = constant %57 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %59:2 = fork [2] %58 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %64 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %65:2 = fork [2] %64 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %68:2 = fork [2] %67 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %69 = shli %43#0, %68#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %71 = shli %43#1, %65#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %74 = shli %43#2, %62#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %76 = shli %43#3, %59#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %80 = addi %79, %30 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%80] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %81 = extui %28#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %83:4 = fork [4] %82 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %84 = shli %83#3, %68#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %86 = shli %83#2, %65#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %87 = trunci %86 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %88 = addi %85, %87 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %89 = shli %83#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %91 = shli %83#0, %59#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %94 = addi %88, %93 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %95 = addi %94, %53 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%95] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %96 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %97 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %98 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %100 = addi %99, %96 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %101 = addi %31, %32 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i6>
    %103:2 = fork [2] %102 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %104 = trunci %103#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %105 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %106 = cmpi ult, %103#1, %105 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %107:8 = fork [8] %106 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %107#0, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %108 = buffer %107#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %108, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %109 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %111 = buffer %107#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %111, %110 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %112 = buffer %40#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i5>
    %113 = buffer %107#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %113, %112 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %114 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %116 = buffer %107#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %116, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %117 = buffer %48, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %107#5, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %107#4, %52#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %118 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <>
    %trueResult_21, %falseResult_22 = cond_br %107#7, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %119:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %120 = buffer %119#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i5>
    %122 = extui %121 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %123:4 = fork [4] %122 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %124 = buffer %falseResult_18, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i5>
    %125:2 = fork [2] %124 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %126 = extui %125#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %127 = buffer %125#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i5>
    %128 = extui %127 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %129 = constant %134 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %130 = buffer %falseResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <>
    %131:2 = fork [2] %130 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %132 = constant %131#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %134 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %136 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %139 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %140 = constant %139 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %141 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %142 = constant %141 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %143 = shli %123#0, %142 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %144 = trunci %143 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %145 = shli %123#1, %140 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %146 = trunci %145 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %147 = addi %144, %146 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %148 = shli %123#2, %138 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %149 = trunci %148 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %150 = shli %123#3, %136 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %151 = trunci %150 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %152 = addi %149, %151 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %153 = addi %147, %152 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %154 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i10>
    %155 = buffer %154, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <i10>
    %156 = addi %153, %155 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_23, %dataResult_24 = store[%156] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %157 = addi %128, %129 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %158:2 = fork [2] %157 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %159 = trunci %158#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %160 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %161 = cmpi ult, %158#1, %160 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %162:5 = fork [5] %161 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %162#0, %159 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %163 = buffer %162#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <i1>
    %trueResult_27, %falseResult_28 = cond_br %163, %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %trueResult_29, %falseResult_30 = cond_br %162#1, %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %162#2, %119#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %164 = buffer %162#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %164, %131#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %165 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %166 = constant %168 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %167 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %168 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %169 = addi %165, %166 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %170:2 = fork [2] %169 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %171 = trunci %170#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %172 = constant %167 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %173 = buffer %170#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <i6>
    %174 = cmpi ult, %173, %172 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %175:2 = fork [2] %174 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %176 = buffer %171, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer46"} : <i5>
    %trueResult_35, %falseResult_36 = cond_br %175#0, %176 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %177 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %trueResult_37, %falseResult_38 = cond_br %175#1, %177 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %178:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

