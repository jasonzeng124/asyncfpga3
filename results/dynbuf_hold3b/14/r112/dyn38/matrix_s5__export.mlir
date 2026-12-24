module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%139, %addressResult_23, %dataResult_24) %194#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %194#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %194#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i5>
    %4 = mux %index [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i5>
    %7:3 = fork [3] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %8 = buffer %trueResult_37, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <>
    %result, %index = control_merge [%0#2, %9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %14 = mux %20#3 [%13, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %16 = mux %20#2 [%7#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = mux %20#0 [%7#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = mux %20#1 [%7#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %19 = buffer %10#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer53"} : <>
    %result_3, %index_4 = control_merge [%19, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %21:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %23:2 = fork [2] %22 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %24 = extui %23#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %25 = extui %23#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %26 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i5>
    %27 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i5>
    %28 = mux %53#5 [%25, %27] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %29:3 = fork [3] %28 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %30 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %31 = buffer %30, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %32 = extui %31 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %33 = extui %29#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %34 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %35 = buffer %53#6, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %37 = mux %36 [%24, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i5>
    %39 = mux %53#2 [%26, %38] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = mux %53#0 [%17, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %44 = extui %43#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %45:4 = fork [4] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %46 = mux %53#1 [%18, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %47 = mux %53#4 [%15#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %48 = mux %53#3 [%15#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %49 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %51:2 = fork [2] %50 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %52 = extui %51#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%21#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %53:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %67:2 = fork [2] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %68 = shli %45#0, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %70 = shli %45#1, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %73 = shli %45#2, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %75 = shli %45#3, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %78 = addi %72, %77 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i10>
    %80 = addi %79, %32 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%80] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %81 = buffer %29#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %82 = buffer %81, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i5>
    %83 = extui %82 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %84:4 = fork [4] %83 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %85 = shli %84#3, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %86 = trunci %85 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %87 = shli %84#2, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %89 = addi %86, %88 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %90 = shli %84#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %91 = trunci %90 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %92 = shli %84#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %93 = trunci %92 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %95 = addi %89, %94 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i10>
    %97 = addi %96, %52 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i10>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_7, %dataResult_8 = load[%99] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %100 = buffer %dataResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %101 = muli %100, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %102 = buffer %37, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %104 = addi %103, %101 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %105 = addi %33, %34 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %106:2 = fork [2] %105 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %107 = trunci %106#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %108 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %109 = cmpi ult, %106#1, %108 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i1>
    %111 = buffer %110, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %112:8 = fork [8] %111 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %113 = buffer %107, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult, %falseResult = cond_br %112#0, %113 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %114 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %116 = buffer %112#6, bufferType = FIFO_BREAK_NONE, numSlots = 7, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %116, %115 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %117 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %112#3, %117 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %112#1, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %118 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %120 = buffer %112#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %120, %119 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %121 = buffer %47, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %112#5, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %112#4, %51#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %123 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %124 = buffer %123, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_21, %falseResult_22 = cond_br %112#7, %124 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %125 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i5>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i5>
    %127 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i5>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i5>
    %129:2 = fork [2] %128 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %130 = extui %129#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %131:4 = fork [4] %130 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %132:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %133 = extui %132#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %134 = extui %132#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %135 = constant %141 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %136 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer42"} : <>
    %138:2 = fork [2] %137 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %139 = constant %138#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %140 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %141 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %143 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %144 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %145 = constant %144 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %146 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %147 = constant %146 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %148 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %149 = constant %148 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %150 = shli %131#0, %149 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %151 = trunci %150 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %152 = shli %131#1, %147 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %153 = trunci %152 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %154 = addi %151, %153 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %155 = shli %131#2, %145 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %156 = trunci %155 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %157 = shli %131#3, %143 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %158 = trunci %157 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %159 = addi %156, %158 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %160 = addi %154, %159 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %161 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <i10>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer43"} : <i10>
    %163 = buffer %162, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <i10>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i10>
    %165 = addi %164, %161 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_23, %dataResult_24 = store[%165] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %166 = addi %134, %135 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %167:2 = fork [2] %166 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %168 = buffer %167#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i6>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i6>
    %170 = trunci %169 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %171 = constant %140 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %172 = cmpi ult, %167#1, %171 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %173 = buffer %172, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i1>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i1>
    %175:5 = fork [5] %174 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %175#0, %170 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %175#3, %126 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %176 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i5>
    %177 = buffer %176, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %175#1, %177 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %175#2, %129#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %175#4, %138#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %178 = buffer %falseResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer54"} : <i5>
    %179 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer56"} : <i5>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i5>
    %181 = extui %180 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %182 = constant %185 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %183 = buffer %falseResult_34, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer55"} : <>
    %184 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %185 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %186 = addi %181, %182 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i6>
    %188:2 = fork [2] %187 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %189 = trunci %188#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %190 = constant %184 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %191 = cmpi ult, %188#1, %190 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i1>
    %193:2 = fork [2] %192 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %193#0, %189 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %193#1, %183 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %194:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

