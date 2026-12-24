module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64, "2" = 1.000000e+00 : f64, "3" = 1.000000e+00 : f64, "4" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%115, %addressResult_23, %dataResult_24) %155#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %155#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %155#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %result, %index = control_merge [%0#2, %trueResult_37]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %6:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %7 = constant %6#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %8 = extui %7 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %9 = mux %15#3 [%8, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i5>
    %11:2 = fork [2] %10 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %12 = mux %15#2 [%5#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %13 = mux %15#0 [%5#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %14 = mux %15#1 [%5#1, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%6#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %15:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %16:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %17 = constant %16#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %19 = extui %18#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %20 = extui %18#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %21 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %22 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %23 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %24 = mux %44#5 [%20, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %26:3 = fork [3] %25 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %27 = extui %26#0 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %28 = extui %26#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %29 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %30 = buffer %44#6, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %31 = mux %30 [%19, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %44#2 [%21, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %33 = mux %44#0 [%22, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %35:2 = fork [2] %34 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %36 = extui %35#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %37:4 = fork [4] %36 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %38 = mux %44#1 [%23, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %39 = mux %44#4 [%11#1, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = mux %44#3 [%11#0, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i5>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %43 = extui %42#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%16#1, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %44:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %47 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %48 = constant %47 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %52:2 = fork [2] %51 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %54 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %55:2 = fork [2] %54 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %59 = shli %37#0, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %60 = trunci %59 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %61 = shli %37#1, %55#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %62 = trunci %61 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %63 = addi %60, %62 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %64 = shli %37#2, %52#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %65 = trunci %64 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %66 = shli %37#3, %49#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %68 = addi %65, %67 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %69 = addi %63, %68 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %70 = addi %69, %27 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%70] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %71 = extui %26#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %73 = shli %72#3, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %75 = shli %72#2, %55#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %78 = shli %72#1, %52#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %80 = shli %72#0, %49#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %82 = addi %79, %81 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %83 = addi %77, %82 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %84 = addi %83, %43 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%84] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %85 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %86 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %87 = buffer %86, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %88 = buffer %87, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %89 = addi %88, %85 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %90 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i6>
    %91 = addi %90, %29 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %92:2 = fork [2] %91 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %93 = trunci %92#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %94 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %95 = cmpi ult, %92#1, %94 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %96:8 = fork [8] %95 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %96#0, %93 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %97 = buffer %96#6, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %97, %89 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %98 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %96#3, %99 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %100 = buffer %35#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %96#1, %100 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %101 = buffer %38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %96#2, %102 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %103 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %96#5, %104 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %105 = buffer %42#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %trueResult_19, %falseResult_20 = cond_br %96#4, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %106 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <>
    %trueResult_21, %falseResult_22 = cond_br %96#7, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %107:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %108 = extui %107#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %109:4 = fork [4] %108 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %110:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %111 = extui %110#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %112 = extui %110#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %113 = constant %117 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %114:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %115 = constant %114#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %116 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %117 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %120 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %121 = constant %120 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %122 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %123 = constant %122 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %124 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %125 = constant %124 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %126 = shli %109#0, %125 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %127 = trunci %126 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %128 = shli %109#1, %123 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %129 = trunci %128 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %131 = shli %109#2, %121 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %132 = trunci %131 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %133 = shli %109#3, %119 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %134 = trunci %133 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %135 = addi %132, %134 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %136 = addi %130, %135 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %137 = addi %136, %111 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %138 = buffer %137, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_23, %dataResult_24 = store[%138] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %139 = addi %112, %113 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %140:2 = fork [2] %139 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %141 = trunci %140#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %142 = constant %116 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %143 = cmpi ult, %140#1, %142 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %144:5 = fork [5] %143 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %144#0, %141 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %144#3, %falseResult_12 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %trueResult_29, %falseResult_30 = cond_br %144#1, %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %144#2, %107#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %trueResult_33, %falseResult_34 = cond_br %144#4, %114#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %145 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %146 = constant %148 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %147 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %148 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %149 = addi %145, %146 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %150:2 = fork [2] %149 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %151 = trunci %150#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %152 = constant %147 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %153 = cmpi ult, %150#1, %152 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %154:2 = fork [2] %153 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %154#0, %151 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %154#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %155:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

