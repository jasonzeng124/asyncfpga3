module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%111, %addressResult_23, %dataResult_24) %151#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %151#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %151#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %6 = constant %5#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %7 = extui %6 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %8 = mux %13#3 [%7, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %9:2 = fork [2] %8 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %10 = mux %13#2 [%4#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %11 = mux %13#0 [%4#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %12 = mux %13#1 [%4#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%5#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %13:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %14:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %17 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %18 = extui %16#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %19 = mux %36#5 [%18, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %20:3 = fork [3] %19 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %21 = extui %20#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %22 = extui %20#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %23 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %24 = buffer %36#6, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i1>
    %25 = mux %24 [%17, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %26 = mux %36#2 [%10, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %27 = mux %36#0 [%11, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %28:2 = fork [2] %27 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %29 = extui %28#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %30:4 = fork [4] %29 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %31 = mux %36#1 [%12, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = mux %36#4 [%9#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %33 = mux %36#3 [%9#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %35 = extui %34#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%14#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %36:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %37 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %39 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %40 = constant %39 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %41:2 = fork [2] %40 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %44:2 = fork [2] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %50:2 = fork [2] %49 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %51 = shli %30#0, %50#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %52 = trunci %51 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %53 = shli %30#1, %47#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %54 = trunci %53 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %55 = addi %52, %54 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %56 = shli %30#2, %44#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %57 = trunci %56 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %58 = shli %30#3, %41#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %59 = trunci %58 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %60 = addi %57, %59 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %61 = addi %55, %60 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %62 = addi %61, %21 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%62] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %63 = extui %20#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %65 = shli %64#3, %50#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %66 = trunci %65 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %67 = shli %64#2, %47#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %68 = trunci %67 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %69 = addi %66, %68 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %70 = shli %64#1, %44#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %72 = shli %64#0, %41#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %73 = trunci %72 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %74 = addi %71, %73 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %75 = addi %69, %74 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %76 = addi %75, %35 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%76] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %77 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %78 = buffer %25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i32>
    %79 = buffer %78, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i32>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %81 = addi %80, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82 = addi %22, %23 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i6>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i6>
    %85:2 = fork [2] %84 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %86 = trunci %85#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %87 = constant %37 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %88 = cmpi ult, %85#1, %87 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %89:8 = fork [8] %88 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %89#0, %86 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %90 = buffer %89#6, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %90, %81 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %91 = buffer %26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i5>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %89#3, %92 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %93 = buffer %28#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %94 = buffer %93, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %89#1, %94 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %95 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %96 = buffer %95, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %89#2, %96 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %97 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i5>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %89#5, %98 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %99 = buffer %34#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %100 = buffer %99, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_19, %falseResult_20 = cond_br %89#4, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %101 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <>
    %trueResult_21, %falseResult_22 = cond_br %89#7, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %103:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %104 = extui %103#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %105:4 = fork [4] %104 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %106:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %107 = extui %106#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %108 = extui %106#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %109 = constant %113 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %110:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %111 = constant %110#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %112 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %113 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %114 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %115 = constant %114 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %117 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %122 = shli %105#0, %121 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %123 = trunci %122 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %124 = shli %105#1, %119 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %125 = trunci %124 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %127 = shli %105#2, %117 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %128 = trunci %127 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %129 = shli %105#3, %115 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %130 = trunci %129 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %132 = addi %126, %131 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %133 = addi %132, %107 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %134 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i10>
    %addressResult_23, %dataResult_24 = store[%134] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %135 = addi %108, %109 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %136:2 = fork [2] %135 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %137 = trunci %136#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %138 = constant %112 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %139 = cmpi ult, %136#1, %138 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %140:5 = fork [5] %139 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %140#0, %137 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %140#3, %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %trueResult_29, %falseResult_30 = cond_br %140#1, %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %140#2, %103#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %140#4, %110#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %141 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %142 = constant %144 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %143 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %144 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %145 = addi %141, %142 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %146:2 = fork [2] %145 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %147 = trunci %146#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %148 = constant %143 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %149 = cmpi ult, %146#1, %148 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %150#0, %147 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %150#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %151:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

