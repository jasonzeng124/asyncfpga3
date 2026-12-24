module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 2.500000e-01 : f64, "2" = 5.000000e-01 : f64, "3" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%179, %addressResult_27, %dataResult_28) %231#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %231#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %231#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %8:2 = fork [2] %7 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %9 = buffer %8#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %10 = constant %9 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %12 = mux %18#2 [%11, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %14:2 = fork [2] %13 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %15 = mux %18#3 [%6#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %16 = mux %18#0 [%6#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %18#1 [%6#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%8#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %18:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %19:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %22 = buffer %21#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i1>
    %23 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i1>
    %24 = extui %23 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %25 = extui %21#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %26 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %28 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %29 = mux %60#2 [%25, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %31:4 = fork [4] %30 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %32 = buffer %31#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %33 = buffer %32, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %34 = extui %33 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %35 = extui %31#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %36 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %37 = extui %31#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %38 = constant %63 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %39 = buffer %60#4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i1>
    %40 = buffer %39, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i1>
    %41 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i32>
    %42 = mux %40 [%24, %41] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %60#5 [%26, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %60#0 [%27, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %48 = extui %47#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %50 = buffer %60#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i1>
    %51 = mux %50 [%28, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %60#6 [%14#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %60#3 [%14#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %57 = buffer %56#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %59 = trunci %56#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%19#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %60:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %63 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %66:4 = fork [4] %65 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %69:4 = fork [4] %68 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %72:4 = fork [4] %71 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %75:4 = fork [4] %74 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %76 = shli %49#0, %75#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %78 = shli %49#1, %72#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %81 = shli %49#2, %69#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %83 = shli %49#3, %66#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %85 = addi %82, %84 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %86 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i10>
    %87 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i10>
    %88 = addi %86, %87 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %89 = buffer %88, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i10>
    %90 = addi %89, %34 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%90] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %91 = buffer %31#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %92 = extui %91 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %93:4 = fork [4] %92 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %94 = shli %93#3, %75#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %96 = shli %93#2, %72#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %99 = shli %93#1, %69#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %100 = trunci %99 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %101 = shli %93#0, %66#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %102 = trunci %101 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %104 = buffer %98, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i10>
    %105 = buffer %103, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i10>
    %106 = addi %104, %105 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i10>
    %108 = addi %107, %58 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%108] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %109 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %110 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %111 = addi %110, %109 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %112 = addi %37, %38 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i6>
    %114:2 = fork [2] %113 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %115 = extui %114#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %116 = shli %49#4, %75#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %117 = trunci %116 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %118 = shli %49#5, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %119 = trunci %118 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %120 = addi %117, %119 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %121 = shli %49#6, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %122 = trunci %121 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %123 = shli %49#7, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %124 = trunci %123 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %126 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i10>
    %127 = buffer %125, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i10>
    %128 = addi %126, %127 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %129 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i10>
    %130 = buffer %128, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i10>
    %131 = addi %130, %129 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%131] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %132 = extui %114#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %133:4 = fork [4] %132 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %134 = shli %133#3, %75#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %135 = trunci %134 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %136 = shli %133#2, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %137 = trunci %136 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %138 = addi %135, %137 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %139 = shli %133#1, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %140 = trunci %139 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %141 = shli %133#0, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %142 = trunci %141 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %143 = addi %140, %142 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %144 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i10>
    %145 = buffer %143, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i10>
    %146 = addi %144, %145 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %147 = buffer %59, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i10>
    %148 = buffer %146, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i10>
    %149 = addi %148, %147 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%149] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %150 = buffer %dataResult_10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %151 = muli %150, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %152 = buffer %111, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i32>
    %153 = addi %152, %151 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %154 = addi %35, %36 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %155:2 = fork [2] %154 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %156 = buffer %155#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i6>
    %157 = trunci %156 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %158 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %159 = buffer %155#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i6>
    %160 = cmpi ult, %159, %158 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %161 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %162:8 = fork [8] %161 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %162#0, %157 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %163 = buffer %162#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %164 = buffer %163, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %164, %153 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %165 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i32>
    %166 = buffer %165, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %162#4, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %162#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %167 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %168 = buffer %167, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %162#2, %168 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %169 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %162#5, %170 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %162#7, %56#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %171 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <>
    %trueResult_25, %falseResult_26 = cond_br %162#6, %171 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %172:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %173 = extui %172#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %174:4 = fork [4] %173 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %175:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %176 = trunci %175#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %177 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <>
    %178:2 = fork [2] %177 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %179 = constant %178#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %180 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %181 = constant %180 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %182 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %183 = constant %182 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %184 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %185 = constant %184 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %186 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %187 = constant %186 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %188 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %189 = constant %188 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %190 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %191 = constant %190 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %192 = shli %174#0, %191 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %193 = trunci %192 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %194 = shli %174#1, %189 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %195 = trunci %194 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %196 = addi %193, %195 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %197 = shli %174#2, %187 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %198 = trunci %197 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %199 = shli %174#3, %185 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %200 = trunci %199 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %202 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer59"} : <i10>
    %203 = buffer %201, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer60"} : <i10>
    %204 = addi %202, %203 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %205 = buffer %176, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer57"} : <i10>
    %206 = buffer %205, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer58"} : <i10>
    %207 = buffer %204, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer61"} : <i10>
    %208 = buffer %207, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer62"} : <i10>
    %209 = addi %208, %206 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_27, %dataResult_28 = store[%209] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %210 = addi %175#1, %183 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %211:2 = fork [2] %210 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %212 = buffer %211#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer64"} : <i32>
    %213 = cmpi ne, %212, %181 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer65"} : <i1>
    %215:5 = fork [5] %214 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %216 = buffer %211#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer63"} : <i32>
    %trueResult_29, %falseResult_30 = cond_br %215#4, %216 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %217 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %215#3, %217 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %218 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %215#0, %218 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %219 = buffer %172#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %215#1, %219 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %220 = buffer %215#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_37, %falseResult_38 = cond_br %220, %178#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %221 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %222 = constant %221 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %223 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %224 = constant %223 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %225 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer67"} : <i32>
    %226 = addi %225, %224 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %227 = buffer %226, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer68"} : <i32>
    %228:2 = fork [2] %227 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %229 = cmpi ne, %228#1, %222 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %230:2 = fork [2] %229 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %230#1, %228#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %230#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %231:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

