module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%80, %addressResult_8, %addressResult_10, %dataResult_11) %209#2 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_0, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%81, %addressResult_12, %addressResult_14, %dataResult_15) %209#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %outputs_2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%82, %addressResult, %addressResult_6, %dataResult_7) %209#0 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "5": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui12"} : <i1> to <i5>
    %3 = mux %9#0 [%2, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %6:7 = fork [7] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = mux %9#1 [%arg0, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %8 = mux %9#2 [%arg1, %trueResult_40] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%0#2, %trueResult_42]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %12:2 = fork [2] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = extui %13 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i1> to <i5>
    %15 = buffer %7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %17 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %18 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %19 = mux %76#7 [%14, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i5>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i5>
    %22:7 = fork [7] %21 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %23 = extui %22#0 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i5> to <i10>
    %24 = extui %22#1 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %25 = extui %22#2 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i5> to <i10>
    %26 = extui %22#3 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i5> to <i10>
    %27 = extui %22#4 {handshake.bb = 2 : ui32, handshake.name = "extui18"} : <i5> to <i10>
    %28 = extui %22#5 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i5> to <i10>
    %29 = extui %22#6 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i6>
    %30 = constant %84 {handshake.bb = 2 : ui32, handshake.name = "constant19", value = 1 : i6} : <>, <i6>
    %31 = mux %76#8 [%16, %trueResult_16] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %33 = buffer %32, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %34:4 = fork [4] %33 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %35 = mux %76#9 [%18, %trueResult_18] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <i32>
    %38:4 = fork [4] %37 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %39 = mux %76#6 [%6#6, %trueResult_20] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i5>, <i5>] to <i5>
    %40 = mux %76#0 [%6#0, %trueResult_22] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %41 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer16"} : <i5>
    %42 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer17"} : <i5>
    %43:2 = fork [2] %42 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i5>
    %44 = extui %43#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i64>
    %45:4 = fork [4] %44 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %46 = mux %76#1 [%6#1, %trueResult_24] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer18"} : <i5>
    %48 = buffer %47, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer19"} : <i5>
    %49:2 = fork [2] %48 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i5>
    %50 = extui %49#1 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i64>
    %51:4 = fork [4] %50 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %52 = mux %76#2 [%6#2, %trueResult_26] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer20"} : <i5>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer21"} : <i5>
    %55:2 = fork [2] %54 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i5>
    %56 = extui %55#1 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i64>
    %57:4 = fork [4] %56 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %58 = mux %76#3 [%6#3, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer22"} : <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer23"} : <i5>
    %61:2 = fork [2] %60 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i5>
    %62 = extui %61#1 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i64>
    %63:4 = fork [4] %62 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %64 = mux %76#4 [%6#4, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer24"} : <i5>
    %66 = buffer %65, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer25"} : <i5>
    %67:2 = fork [2] %66 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i5>
    %68 = extui %67#1 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i64>
    %69:4 = fork [4] %68 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %70 = mux %76#5 [%6#5, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i5>, <i5>] to <i5>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer26"} : <i5>
    %72 = buffer %71, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer27"} : <i5>
    %73:2 = fork [2] %72 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i5>
    %74 = extui %73#1 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i64>
    %75:4 = fork [4] %74 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%12#1, %trueResult_34]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %76:10 = fork [10] %index_5 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i1>
    %77 = buffer %result_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer28"} : <>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer29"} : <>
    %79:4 = fork [4] %78 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <>
    %80 = constant %79#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 1 : i32} : <>, <i32>
    %81 = constant %79#1 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %82 = constant %79#2 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %83 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %84 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %85 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %86 = constant %85 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 4 : i32} : <>, <i32>
    %87:3 = fork [3] %86 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %88 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %89 = constant %88 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i64} : <>, <i64>
    %90:6 = fork [6] %89 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i64>
    %91 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %92 = constant %91 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 3 : i64} : <>, <i64>
    %93:6 = fork [6] %92 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i64>
    %94 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %95 = constant %94 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 2 : i64} : <>, <i64>
    %96:6 = fork [6] %95 {handshake.bb = 2 : ui32, handshake.name = "fork24"} : <i64>
    %97 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %98 = constant %97 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 1 : i64} : <>, <i64>
    %99:6 = fork [6] %98 {handshake.bb = 2 : ui32, handshake.name = "fork25"} : <i64>
    %100 = shli %45#0, %99#5 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %101 = trunci %100 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %102 = shli %45#1, %96#5 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %103 = trunci %102 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %104 = addi %101, %103 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %105 = shli %45#2, %93#5 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %107 = shli %45#3, %90#5 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %110 = addi %104, %109 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %111 = addi %110, %23 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%111] %outputs_2 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %112 = subi %dataResult, %34#3 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %113 = muli %112, %38#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %114 = shrsi %113, %87#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %115 = shli %51#0, %99#4 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %116 = trunci %115 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %117 = shli %51#1, %96#4 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %119 = addi %116, %118 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %120 = shli %51#2, %93#4 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %121 = trunci %120 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %122 = shli %51#3, %90#4 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %124 = addi %121, %123 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %125 = addi %119, %124 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i10>
    %126 = addi %125, %24 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%126] %114 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %127 = shli %57#0, %99#3 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %128 = trunci %127 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %129 = shli %57#1, %96#3 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %130 = trunci %129 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 2 : ui32, handshake.name = "addi14"} : <i10>
    %132 = shli %57#2, %93#3 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %134 = shli %57#3, %90#3 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %137 = addi %131, %136 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %138 = addi %137, %25 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%138] %outputs {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %139 = subi %dataResult_9, %34#2 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %140 = muli %139, %38#2 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %141 = shrsi %140, %87#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %142 = shli %63#0, %99#2 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %143 = trunci %142 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %144 = shli %63#1, %96#2 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %146 = addi %143, %145 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %147 = shli %63#2, %93#2 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %148 = trunci %147 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %149 = shli %63#3, %90#2 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %151 = addi %148, %150 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %152 = addi %146, %151 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %153 = addi %152, %26 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%153] %141 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %154 = shli %69#0, %99#1 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %155 = trunci %154 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %156 = shli %69#1, %96#1 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %159 = shli %69#2, %93#1 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %161 = shli %69#3, %90#1 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %164 = addi %158, %163 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %165 = addi %164, %27 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%165] %outputs_0 {handshake.bb = 2 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %166 = subi %dataResult_13, %34#1 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %167 = muli %166, %38#1 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %168 = shrsi %167, %87#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %169 = shli %75#0, %99#0 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %171 = shli %75#1, %96#0 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %172 = trunci %171 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %174 = shli %75#2, %93#0 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %175 = trunci %174 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %176 = shli %75#3, %90#0 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %177 = trunci %176 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %179 = addi %173, %178 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %180 = addi %179, %28 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%180] %168 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %181 = addi %29, %30 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %182:2 = fork [2] %181 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %183 = trunci %182#0 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i6> to <i5>
    %184 = constant %83 {handshake.bb = 2 : ui32, handshake.name = "constant20", value = 30 : i6} : <>, <i6>
    %185 = cmpi ult, %182#1, %184 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %186:11 = fork [11] %185 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult, %falseResult = cond_br %186#0, %183 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_16, %falseResult_17 = cond_br %186#8, %34#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %186#9, %38#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %187 = buffer %39, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer14"} : <i5>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer15"} : <i5>
    %trueResult_20, %falseResult_21 = cond_br %186#7, %188 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_22, %falseResult_23 = cond_br %186#1, %43#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    sink %falseResult_23 {handshake.name = "sink1"} : <i5>
    %trueResult_24, %falseResult_25 = cond_br %186#2, %49#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    sink %falseResult_25 {handshake.name = "sink2"} : <i5>
    %trueResult_26, %falseResult_27 = cond_br %186#3, %55#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    sink %falseResult_27 {handshake.name = "sink3"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %186#4, %61#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_29 {handshake.name = "sink4"} : <i5>
    %trueResult_30, %falseResult_31 = cond_br %186#5, %67#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i5>
    sink %falseResult_31 {handshake.name = "sink5"} : <i5>
    %trueResult_32, %falseResult_33 = cond_br %186#6, %73#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_33 {handshake.name = "sink6"} : <i5>
    %trueResult_34, %falseResult_35 = cond_br %186#10, %79#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %189 = buffer %falseResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i5>
    %190 = buffer %189, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i5>
    %191 = extui %190 {handshake.bb = 3 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %192 = constant %194 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %193 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %194 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %195 = addi %191, %192 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %196:2 = fork [2] %195 {handshake.bb = 3 : ui32, handshake.name = "fork28"} : <i6>
    %197 = trunci %196#0 {handshake.bb = 3 : ui32, handshake.name = "trunci25"} : <i6> to <i5>
    %198 = constant %193 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %199 = cmpi ult, %196#1, %198 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i6>
    %200:4 = fork [4] %199 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %200#0, %197 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_37 {handshake.name = "sink8"} : <i5>
    %201 = buffer %falseResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i32>
    %202 = buffer %201, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %200#1, %202 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink9"} : <i32>
    %203 = buffer %falseResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i32>
    %204 = buffer %203, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %200#2, %204 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink10"} : <i32>
    %205 = buffer %falseResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <>
    %trueResult_42, %falseResult_43 = cond_br %200#3, %206 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %207 = buffer %falseResult_43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <>
    %209:3 = fork [3] %208 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

