module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 5.000000e-01 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%74, %addressResult_8, %addressResult_10, %dataResult_11) %211#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%75, %addressResult_12, %addressResult_14, %dataResult_15) %211#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%76, %addressResult, %addressResult_6, %dataResult_7) %211#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %10#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = mux %10#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = buffer %10#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i1>
    %9 = mux %8 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %10:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %11 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %15 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = mux %72#7 [%14, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %19:7 = fork [7] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %20 = extui %19#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %21 = buffer %19#1, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %22 = extui %21 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %23 = extui %19#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %24 = extui %19#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %25 = extui %19#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %26 = buffer %19#5, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i5>
    %27 = extui %26 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %28 = extui %19#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %29 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %30 = buffer %15, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %31 = mux %72#8 [%30, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %35 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %36 = mux %72#9 [%35, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %40 = mux %72#6 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = mux %72#0 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %46 = mux %72#1 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %50:4 = fork [4] %49 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %51 = mux %72#2 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %55:4 = fork [4] %54 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %56 = mux %72#3 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %60:4 = fork [4] %59 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %61 = mux %72#4 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %62 = buffer %61, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %63:2 = fork [2] %62 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %64 = extui %63#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %65:4 = fork [4] %64 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %66 = mux %72#5 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %67 = buffer %66, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i5>
    %69:2 = fork [2] %68 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %70 = extui %69#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %71:4 = fork [4] %70 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%12#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %72:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %73:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %74 = constant %73#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %75 = constant %73#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %76 = constant %73#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %79 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %80 = constant %79 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %81:3 = fork [3] %80 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %82 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %83 = constant %82 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %84:6 = fork [6] %83 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %87:6 = fork [6] %86 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %90:6 = fork [6] %89 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %94 = shli %45#0, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %95 = trunci %94 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %96 = shli %45#1, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %97 = trunci %96 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %99 = shli %45#2, %87#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %101 = shli %45#3, %84#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %104 = addi %98, %103 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %105 = addi %104, %20 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%105] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %106 = subi %dataResult, %34#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %107 = muli %106, %39#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %108 = shrsi %107, %81#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %109 = shli %50#0, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %111 = shli %50#1, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %112 = trunci %111 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %113 = addi %110, %112 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %114 = shli %50#2, %87#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %115 = trunci %114 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %116 = shli %50#3, %84#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %117 = trunci %116 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %118 = addi %115, %117 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %119 = addi %113, %118 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i10>
    %121 = buffer %120, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i10>
    %122 = addi %121, %22 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%122] %108 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %123 = shli %55#0, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %125 = shli %55#1, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %128 = shli %55#2, %87#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %129 = trunci %128 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %130 = shli %55#3, %84#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %132 = addi %129, %131 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %133 = addi %127, %132 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %134 = addi %133, %23 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%134] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %135 = subi %dataResult_9, %34#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %136 = muli %135, %39#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %137 = shrsi %136, %81#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %138 = shli %60#0, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %140 = shli %60#1, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %143 = shli %60#2, %87#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %144 = trunci %143 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %145 = shli %60#3, %84#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %146 = trunci %145 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %147 = addi %144, %146 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %148 = addi %142, %147 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %149 = addi %148, %24 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %150 = buffer %149, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i10>
    %addressResult_10, %dataResult_11 = store[%150] %137 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %151 = shli %65#0, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %153 = shli %65#1, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %156 = shli %65#2, %87#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %158 = shli %65#3, %84#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %159 = trunci %158 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %160 = addi %157, %159 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %161 = addi %155, %160 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %162 = addi %161, %25 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%162] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %163 = subi %dataResult_13, %34#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %164 = muli %163, %39#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %165 = shrsi %164, %81#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %166 = buffer %93#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i64>
    %167 = shli %71#0, %166 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %168 = trunci %167 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %169 = buffer %90#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i64>
    %170 = shli %71#1, %169 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %171 = trunci %170 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %172 = addi %168, %171 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %173 = buffer %87#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i64>
    %174 = shli %71#2, %173 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = buffer %84#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i64>
    %177 = shli %71#3, %176 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %178 = trunci %177 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %179 = addi %175, %178 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %180 = addi %172, %179 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %181 = addi %180, %27 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %182 = buffer %181, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i10>
    %addressResult_14, %dataResult_15 = store[%182] %165 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %183 = addi %28, %29 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %184:2 = fork [2] %183 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %185 = buffer %184#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer38"} : <i6>
    %186 = trunci %185 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %187 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %188 = cmpi ult, %184#1, %187 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %189 = buffer %188, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer39"} : <i1>
    %190:11 = fork [11] %189 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %190#0, %186 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %190#8, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %190#9, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %191 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %192 = buffer %191, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %190#7, %192 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %193 = buffer %43#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %trueResult_22, %falseResult_23 = cond_br %190#1, %193 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %194 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %190#2, %194 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %195 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %190#3, %195 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %196 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %190#4, %196 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %197 = buffer %63#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %190#5, %197 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %190#6, %69#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %198 = buffer %73#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_34, %falseResult_35 = cond_br %190#10, %198 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %199 = extui %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %200 = constant %202 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %202 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %203 = buffer %199, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i6>
    %204 = addi %203, %200 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %205:2 = fork [2] %204 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %206 = trunci %205#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %207 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %208 = cmpi ult, %205#1, %207 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %209:4 = fork [4] %208 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %209#0, %206 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %210 = buffer %209#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %210, %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %209#2, %falseResult_19 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %209#3, %falseResult_35 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %211:3 = fork [3] %falseResult_43 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

