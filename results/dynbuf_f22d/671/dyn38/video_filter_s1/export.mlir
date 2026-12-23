module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [2 : ui32], "1" = [2 : ui32, 3 : ui32, 1 : ui32]}>, resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%65, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %298#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%66, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %298#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%67, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %298#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "6": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "7": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "8": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %3 = mux %7#0 [%2, %trueResult_48] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4:7 = fork [7] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %5 = mux %7#1 [%arg0, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %7#2 [%arg1, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_54]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %8:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %9 = constant %8#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %10 = extui %9 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %11 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i32>
    %12 = mux %61#0 [%10, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %13:8 = fork [8] %12 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %14 = extui %13#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %15 = extui %13#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %16 = extui %13#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %17 = extui %13#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %18 = extui %13#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %19 = extui %13#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %20 = extui %13#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %21 = constant %69 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %22 = extui %13#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %23 = constant %70 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %24 = buffer %61#7, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i1>
    %25 = buffer %trueResult_28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer36"} : <i32>
    %26 = mux %24 [%11, %25] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer1"} : <i32>
    %28:7 = fork [7] %27 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %29 = mux %61#8 [%6, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i32>
    %31 = buffer %30, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i32>
    %32:7 = fork [7] %31 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %33 = mux %61#9 [%4#6, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = buffer %trueResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer37"} : <i32>
    %35 = mux %61#1 [%4#0, %34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %37 = extui %36#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %38:8 = fork [8] %37 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %39 = mux %61#2 [%4#1, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %41 = extui %40#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %42:8 = fork [8] %41 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %43 = mux %61#3 [%4#2, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %46:8 = fork [8] %45 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %47 = mux %61#4 [%4#3, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %50:8 = fork [8] %49 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %51 = mux %61#5 [%4#4, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %53:2 = fork [2] %52 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %54 = extui %53#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %55:8 = fork [8] %54 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %56 = mux %61#6 [%4#5, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %57 = buffer %56, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i32>
    %58:2 = fork [2] %57 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %59 = extui %58#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %60:8 = fork [8] %59 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%8#1, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %61:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %62 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <>
    %64:4 = fork [4] %63 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %65 = constant %64#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 2 : i32} : <>, <i32>
    %66 = constant %64#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 2 : i32} : <>, <i32>
    %67 = constant %64#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %69 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %70 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %71 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %72 = constant %71 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %73:6 = fork [6] %72 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %74 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %75 = constant %74 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %76:12 = fork [12] %75 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %77 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %78 = constant %77 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %79:12 = fork [12] %78 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %80 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %81 = constant %80 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %82:12 = fork [12] %81 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %84 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %85:12 = fork [12] %84 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %86 = shli %38#0, %85#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %88 = shli %38#1, %82#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %89 = trunci %88 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %90 = addi %87, %89 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %91 = shli %38#2, %79#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %92 = trunci %91 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %93 = shli %38#3, %76#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %94 = trunci %93 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %95 = addi %92, %94 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %96 = addi %90, %95 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %97 = addi %96, %14 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%97] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %98 = subi %dataResult, %28#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %99 = muli %98, %32#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %100 = shrsi %99, %73#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %101 = shli %42#0, %85#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %102 = trunci %101 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %103 = shli %42#1, %82#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %104 = trunci %103 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %105 = addi %102, %104 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %106 = shli %42#2, %79#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %107 = trunci %106 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %108 = shli %42#3, %76#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %109 = trunci %108 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %110 = addi %107, %109 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %111 = addi %105, %110 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %112 = addi %111, %15 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i10>
    %114 = buffer %113, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i10>
    %addressResult_6, %dataResult_7 = store[%114] %100 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %115 = shli %46#0, %85#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %117 = shli %46#1, %82#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %120 = shli %46#2, %79#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %122 = shli %46#3, %76#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %126 = addi %125, %16 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%126] %outputs#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %127 = subi %dataResult_9, %28#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %128 = muli %127, %32#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %129 = shrsi %128, %73#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %130 = shli %50#0, %85#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %131 = trunci %130 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %132 = shli %50#1, %82#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %134 = addi %131, %133 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %135 = shli %50#2, %79#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %136 = trunci %135 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %137 = shli %50#3, %76#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %139 = addi %136, %138 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %140 = addi %134, %139 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %141 = addi %140, %17 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i10>
    %143 = buffer %142, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i10>
    %addressResult_10, %dataResult_11 = store[%143] %129 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %144 = shli %55#0, %85#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %146 = shli %55#1, %82#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %149 = shli %55#2, %79#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %151 = shli %55#3, %76#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %154 = addi %148, %153 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %155 = addi %154, %18 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%155] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %156 = subi %dataResult_13, %28#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %157 = muli %156, %32#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %158 = shrsi %157, %73#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %159 = shli %60#0, %85#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %161 = shli %60#1, %82#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %164 = shli %60#2, %79#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %166 = shli %60#3, %76#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %169 = addi %163, %168 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %170 = addi %169, %19 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %171 = buffer %170, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i10>
    %172 = buffer %171, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i10>
    %addressResult_14, %dataResult_15 = store[%172] %158 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %173 = addi %22, %23 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %174:6 = fork [6] %173 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %175 = extui %174#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %176 = extui %174#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %177 = extui %174#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %178 = extui %174#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %179 = extui %174#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %180 = extui %174#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %181 = shli %38#4, %85#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %183 = shli %38#5, %82#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %184 = trunci %183 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %185 = addi %182, %184 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %186 = shli %38#6, %79#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %187 = trunci %186 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %188 = shli %38#7, %76#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %189 = trunci %188 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %190 = addi %187, %189 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %191 = addi %185, %190 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %192 = addi %191, %175 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%192] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %193 = subi %dataResult_17, %28#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %194 = muli %193, %32#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %195 = shrsi %194, %73#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %196 = shli %42#4, %85#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %198 = shli %42#5, %82#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %199 = trunci %198 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %200 = addi %197, %199 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %201 = shli %42#6, %79#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %202 = trunci %201 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %203 = shli %42#7, %76#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %204 = trunci %203 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %205 = addi %202, %204 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %206 = addi %200, %205 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %207 = addi %206, %176 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i10>
    %209 = buffer %208, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <i10>
    %addressResult_18, %dataResult_19 = store[%209] %195 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %210 = shli %46#4, %85#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %211 = trunci %210 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %212 = shli %46#5, %82#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %213 = trunci %212 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %214 = addi %211, %213 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %215 = shli %46#6, %79#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %216 = trunci %215 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %217 = shli %46#7, %76#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %218 = trunci %217 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %219 = addi %216, %218 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %220 = addi %214, %219 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %221 = addi %220, %177 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%221] %outputs#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %222 = subi %dataResult_21, %28#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %223 = muli %222, %32#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %224 = shrsi %223, %73#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %225 = shli %50#4, %85#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %226 = trunci %225 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %227 = shli %50#5, %82#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %228 = trunci %227 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %229 = addi %226, %228 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %230 = shli %50#6, %79#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %231 = trunci %230 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %232 = shli %50#7, %76#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %233 = trunci %232 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %234 = addi %231, %233 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %235 = buffer %229, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <i10>
    %236 = buffer %234, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer30"} : <i10>
    %237 = buffer %236, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer31"} : <i10>
    %238 = addi %235, %237 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %239 = buffer %178, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i10>
    %240 = addi %238, %239 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %addressResult_22, %dataResult_23 = store[%240] %224 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %241 = shli %55#4, %85#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %242 = trunci %241 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %243 = shli %55#5, %82#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %244 = trunci %243 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %245 = addi %242, %244 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %246 = shli %55#6, %79#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %247 = trunci %246 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %248 = shli %55#7, %76#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %250 = addi %247, %249 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %251 = addi %245, %250 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %252 = addi %251, %179 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%252] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %253 = subi %dataResult_25, %28#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %254 = muli %253, %32#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %255 = shrsi %254, %73#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %256 = shli %60#4, %85#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %257 = trunci %256 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %258 = shli %60#5, %82#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %259 = trunci %258 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %260 = addi %257, %259 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %261 = shli %60#6, %79#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %262 = trunci %261 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %263 = shli %60#7, %76#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %264 = trunci %263 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %265 = addi %262, %264 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %266 = addi %260, %265 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %267 = addi %266, %180 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %268 = buffer %267, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer32"} : <i10>
    %addressResult_26, %dataResult_27 = store[%268] %255 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %269 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer0"} : <i6>
    %270 = addi %269, %21 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %271:2 = fork [2] %270 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %272 = buffer %271#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer33"} : <i6>
    %273 = trunci %272 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %274 = constant %68 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %275 = buffer %271#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer34"} : <i6>
    %276 = buffer %275, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer35"} : <i6>
    %277 = cmpi ult, %276, %274 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %278:11 = fork [11] %277 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %278#0, %273 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %278#1, %28#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %278#2, %32#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %279 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %280 = buffer %279, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %278#3, %280 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %281 = buffer %36#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %278#10, %281 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %282 = buffer %40#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %283 = buffer %282, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %278#9, %283 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %284 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %285 = buffer %284, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %278#8, %285 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %286 = buffer %48#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %287 = buffer %286, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %278#7, %287 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %288 = buffer %53#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %278#6, %288 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %289 = buffer %58#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %278#5, %289 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %278#4, %64#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %290 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %291 = constant %290 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %292 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %293 = constant %292 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %294 = addi %falseResult_33, %293 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %295:2 = fork [2] %294 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %296 = cmpi ne, %295#1, %291 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %297:4 = fork [4] %296 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %297#3, %295#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_49 {handshake.name = "sink8"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %297#2, %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink9"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %297#1, %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink10"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %297#0, %falseResult_47 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %298:3 = fork [3] %falseResult_55 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

