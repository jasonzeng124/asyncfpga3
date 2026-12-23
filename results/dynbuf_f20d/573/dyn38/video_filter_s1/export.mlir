module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 1.000000e+00 : f64, "1" = 1.000000e+00 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%69, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %291#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%70, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %291#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%71, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %291#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %8#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5:7 = fork [7] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %6 = mux %8#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %8#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %12 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %13 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %14 = mux %67#0 [%11, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %16:8 = fork [8] %15 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %17 = extui %16#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %18 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %19 = extui %16#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %20 = extui %16#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %21 = extui %16#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %22 = extui %16#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %23 = extui %16#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %24 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %25 = extui %16#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %26 = constant %74 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %27 = mux %67#7 [%12, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %29 = buffer %28, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %30:7 = fork [7] %29 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %31 = mux %67#8 [%13, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %34:7 = fork [7] %33 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %35 = mux %67#9 [%5#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %67#1 [%5#0, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %39 = extui %38#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %40:8 = fork [8] %39 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %41 = mux %67#2 [%5#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = buffer %41, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %43 = buffer %42, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %46:8 = fork [8] %45 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %47 = mux %67#3 [%5#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %51:8 = fork [8] %50 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %52 = mux %67#4 [%5#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %55 = extui %54#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %56:8 = fork [8] %55 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %57 = mux %67#5 [%5#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %58 = buffer %57, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %60 = extui %59#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %61:8 = fork [8] %60 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %62 = mux %67#6 [%5#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%9#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %67:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %68:4 = fork [4] %result_4 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %69 = constant %68#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %70 = constant %68#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %71 = constant %68#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %72 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %73 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %74 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %75 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %76 = constant %75 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %77:6 = fork [6] %76 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %78 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %79 = constant %78 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %80:12 = fork [12] %79 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %81 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %82 = constant %81 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %83:12 = fork [12] %82 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %85 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %86:12 = fork [12] %85 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %87 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %88 = constant %87 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %89:12 = fork [12] %88 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %90 = shli %40#0, %89#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %92 = shli %40#1, %86#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %95 = shli %40#2, %83#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %97 = shli %40#3, %80#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %98 = trunci %97 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %100 = addi %94, %99 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %101 = addi %100, %17 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%101] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %102 = subi %dataResult, %30#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %103 = muli %102, %34#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %104 = shrsi %103, %77#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %105 = shli %46#0, %89#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %107 = shli %46#1, %86#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %110 = shli %46#2, %83#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %112 = shli %46#3, %80#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %115 = addi %109, %114 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %116 = addi %115, %18 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %117 = buffer %116, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %addressResult_6, %dataResult_7 = store[%117] %104 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %118 = shli %51#0, %89#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %119 = trunci %118 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %120 = shli %51#1, %86#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %123 = shli %51#2, %83#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %124 = trunci %123 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %125 = shli %51#3, %80#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %126 = trunci %125 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %127 = addi %124, %126 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %128 = addi %122, %127 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %129 = addi %128, %19 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%129] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %130 = subi %dataResult_9, %30#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %131 = muli %130, %34#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %132 = shrsi %131, %77#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %133 = shli %56#0, %89#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %135 = shli %56#1, %86#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %137 = addi %134, %136 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %138 = shli %56#2, %83#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %139 = trunci %138 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %140 = shli %56#3, %80#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %141 = trunci %140 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %142 = addi %139, %141 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %143 = addi %137, %142 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %144 = addi %143, %20 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %145 = buffer %144, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %addressResult_10, %dataResult_11 = store[%145] %132 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %146 = shli %61#0, %89#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %148 = shli %61#1, %86#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %149 = trunci %148 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %150 = addi %147, %149 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %151 = shli %61#2, %83#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %153 = shli %61#3, %80#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %154 = trunci %153 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %156 = addi %150, %155 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %157 = addi %156, %21 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%157] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %158 = subi %dataResult_13, %30#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %159 = muli %158, %34#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %160 = shrsi %159, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %161 = shli %66#0, %89#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %163 = shli %66#1, %86#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %164 = trunci %163 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %165 = addi %162, %164 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %166 = shli %66#2, %83#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %168 = shli %66#3, %80#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %169 = trunci %168 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %170 = addi %167, %169 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %171 = addi %165, %170 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %172 = addi %171, %22 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %173 = buffer %172, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %addressResult_14, %dataResult_15 = store[%173] %160 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %174 = addi %25, %26 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %175:6 = fork [6] %174 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %176 = extui %175#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %177 = extui %175#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %178 = extui %175#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %179 = extui %175#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %180 = extui %175#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %181 = extui %175#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %182 = shli %40#4, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %183 = trunci %182 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %184 = shli %40#5, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %186 = addi %183, %185 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %187 = shli %40#6, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %188 = trunci %187 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %189 = shli %40#7, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %190 = trunci %189 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %191 = addi %188, %190 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %192 = addi %186, %191 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %193 = addi %192, %176 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%193] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %194 = subi %dataResult_17, %30#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %195 = muli %194, %34#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %196 = shrsi %195, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %197 = shli %46#4, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %198 = trunci %197 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %199 = shli %46#5, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %201 = addi %198, %200 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %202 = shli %46#6, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %203 = trunci %202 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %204 = shli %46#7, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %205 = trunci %204 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %206 = addi %203, %205 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %207 = addi %201, %206 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %208 = addi %207, %177 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_18, %dataResult_19 = store[%209] %196 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %210 = shli %51#4, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %212 = shli %51#5, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %215 = shli %51#6, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %216 = trunci %215 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %217 = shli %51#7, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %218 = trunci %217 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %219 = addi %216, %218 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %220 = addi %214, %219 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %221 = addi %220, %178 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%221] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %222 = subi %dataResult_21, %30#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %223 = muli %222, %34#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %224 = shrsi %223, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %225 = shli %56#4, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %227 = shli %56#5, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %228 = trunci %227 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %229 = addi %226, %228 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %230 = shli %56#6, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %232 = shli %56#7, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %233 = trunci %232 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %234 = addi %231, %233 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %235 = addi %229, %234 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %236 = addi %235, %179 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %237 = buffer %236, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %addressResult_22, %dataResult_23 = store[%237] %224 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %238 = shli %61#4, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %239 = trunci %238 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %240 = shli %61#5, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %242 = addi %239, %241 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %243 = shli %61#6, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %245 = shli %61#7, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %246 = trunci %245 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %247 = addi %244, %246 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %248 = addi %242, %247 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %249 = addi %248, %180 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%249] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %250 = subi %dataResult_25, %30#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %251 = muli %250, %34#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %252 = shrsi %251, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %253 = shli %66#4, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %255 = buffer %86#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i64>
    %256 = shli %66#5, %255 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %258 = addi %254, %257 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %259 = shli %66#6, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %260 = trunci %259 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %261 = shli %66#7, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %263 = addi %260, %262 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %264 = addi %258, %263 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %265 = addi %264, %181 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %266 = buffer %265, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %addressResult_26, %dataResult_27 = store[%266] %252 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %267 = addi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i6>
    %269:2 = fork [2] %268 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %270 = trunci %269#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %271 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %272 = cmpi ult, %269#1, %271 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %273:11 = fork [11] %272 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %273#0, %270 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %273#1, %30#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %273#2, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %274 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %275 = buffer %274, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %273#3, %275 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %276 = buffer %38#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %273#10, %276 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %277 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %273#9, %277 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %278 = buffer %49#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %273#8, %278 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %279 = buffer %54#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %273#7, %279 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %280 = buffer %59#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %273#6, %280 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %281 = buffer %64#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %273#5, %281 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %282 = buffer %68#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <>
    %trueResult_46, %falseResult_47 = cond_br %273#4, %282 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %283 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %284 = constant %283 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %285 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %286 = constant %285 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %287 = addi %falseResult_33, %286 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %288:2 = fork [2] %287 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %289 = cmpi ne, %288#1, %284 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %290:4 = fork [4] %289 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %290#3, %288#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %290#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %290#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %290#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %291:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

