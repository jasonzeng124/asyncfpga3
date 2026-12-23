module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%201, %addressResult_23, %dataResult_24) %274#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %274#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %274#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer139"} : <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer140"} : <i5>
    %5 = mux %index [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer126"} : <i5>
    %7 = buffer %6, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer127"} : <i5>
    %8:3 = fork [3] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %9 = buffer %trueResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer141"} : <>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer142"} : <>
    %result, %index = control_merge [%0#2, %10]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %12 = constant %11#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer73"} : <i5>
    %15 = buffer %trueResult_25, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer122"} : <i5>
    %16 = mux %28#3 [%14, %15] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %17 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <i5>
    %18:2 = fork [2] %17 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %19 = buffer %28#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer76"} : <i1>
    %20 = mux %19 [%8#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %21 = mux %28#0 [%8#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %22 = buffer %trueResult_31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer123"} : <i5>
    %23 = mux %28#1 [%8#1, %22] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %24 = buffer %trueResult_33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer124"} : <>
    %25 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer125"} : <>
    %26 = buffer %11#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer128"} : <>
    %27 = buffer %26, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer129"} : <>
    %result_3, %index_4 = control_merge [%27, %25]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %28:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %29:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %30 = buffer %29#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer77"} : <>
    %31 = constant %30 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer79"} : <i1>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %34 = buffer %33#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer82"} : <i1>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer83"} : <i1>
    %36 = extui %35 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %37 = buffer %33#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer80"} : <i1>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer81"} : <i1>
    %39 = extui %38 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %40 = buffer %23, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer75"} : <i5>
    %41 = buffer %29#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer78"} : <>
    %42 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer69"} : <i5>
    %43 = mux %74#5 [%39, %42] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %44:3 = fork [3] %43 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %45 = buffer %44#0, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %46 = extui %45 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %47 = extui %44#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %48 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %49 = buffer %74#6, bufferType = FIFO_BREAK_NONE, numSlots = 5, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %50 = buffer %49, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %51 = mux %50 [%36, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %74#2 [%20, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %53 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer84"} : <i5>
    %54 = mux %74#0 [%53, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %56 = buffer %55, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i5>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %58 = extui %57#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i64>
    %60:4 = fork [4] %59 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %61 = mux %74#1 [%40, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %62 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i5>
    %63 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer85"} : <i5>
    %64 = mux %74#4 [%63, %62] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %65 = buffer %74#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %66 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i5>
    %67 = mux %65 [%18#0, %66] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %69 = buffer %68, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %71 = extui %70#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %72 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer72"} : <>
    %73 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer86"} : <>
    %result_5, %index_6 = control_merge [%73, %72]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %74:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %79 = buffer %78, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i64>
    %80 = buffer %79, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i64>
    %81:2 = fork [2] %80 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %90 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %91:2 = fork [2] %90 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %92 = buffer %91#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i64>
    %93 = shli %60#0, %92 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %95 = shli %60#1, %87#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %98 = buffer %60#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i64>
    %99 = buffer %98, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i64>
    %100 = shli %99, %84#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %101 = trunci %100 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %102 = buffer %81#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i64>
    %103 = shli %60#3, %102 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %104 = buffer %103, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i64>
    %105 = buffer %104, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %107 = buffer %101, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i10>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i10>
    %109 = addi %108, %106 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %110 = buffer %97, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i10>
    %111 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i10>
    %112 = addi %110, %111 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i10>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i10>
    %115 = addi %114, %46 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i10>
    %117 = buffer %116, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i10>
    %addressResult, %dataResult = load[%117] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %118 = buffer %44#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %120 = extui %119 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %121 = buffer %120, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i64>
    %122:4 = fork [4] %121 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %123 = buffer %91#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i64>
    %124 = shli %122#3, %123 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %125 = buffer %124, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i64>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i64>
    %127 = trunci %126 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %128 = buffer %87#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i64>
    %129 = buffer %122#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i64>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i64>
    %131 = shli %130, %128 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %132 = trunci %131 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i10>
    %134 = addi %127, %133 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %135 = buffer %122#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i64>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i64>
    %137 = shli %136, %84#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i64>
    %139 = trunci %138 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %140 = shli %122#0, %81#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %141 = buffer %140, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i64>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i64>
    %143 = trunci %142 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %144 = addi %139, %143 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %145 = buffer %134, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i10>
    %146 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i10>
    %147 = addi %145, %146 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %148 = buffer %71, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i10>
    %149 = addi %147, %148 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i10>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i10>
    %addressResult_7, %dataResult_8 = load[%151] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %152 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %153 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %154 = buffer %152, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i32>
    %155 = addi %153, %154 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %156 = addi %47, %48 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %157:2 = fork [2] %156 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %158 = trunci %157#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %159 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %160 = buffer %157#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i6>
    %161 = buffer %159, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <i6>
    %162 = cmpi ult, %160, %161 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer59"} : <i1>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer60"} : <i1>
    %165:8 = fork [8] %164 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %166 = buffer %158, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i5>
    %trueResult, %falseResult = cond_br %165#0, %166 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %167 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i32>
    %168 = buffer %165#6, bufferType = FIFO_BREAK_NONE, numSlots = 6, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer67"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %168, %167 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %169 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %170 = buffer %169, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %171 = buffer %165#3, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer64"} : <i1>
    %trueResult_11, %falseResult_12 = cond_br %171, %170 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %172 = buffer %165#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer61"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %172, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %173 = buffer %61, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i5>
    %174 = buffer %173, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %175 = buffer %165#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer62"} : <i1>
    %176 = buffer %175, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer63"} : <i1>
    %trueResult_15, %falseResult_16 = cond_br %176, %174 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %177 = buffer %64, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %178 = buffer %177, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %165#5, %178 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %179 = buffer %165#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer65"} : <i1>
    %180 = buffer %179, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer66"} : <i1>
    %trueResult_19, %falseResult_20 = cond_br %180, %70#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %181 = buffer %result_5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %182 = buffer %165#7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer68"} : <i1>
    %trueResult_21, %falseResult_22 = cond_br %182, %181 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %183 = buffer %falseResult_10, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer87"} : <i32>
    %184 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer94"} : <i5>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer95"} : <i5>
    %186:2 = fork [2] %185 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %187 = extui %186#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %188 = buffer %187, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer96"} : <i64>
    %189:4 = fork [4] %188 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %190 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer99"} : <i5>
    %191:2 = fork [2] %190 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %192 = buffer %191#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer100"} : <i5>
    %193 = extui %192 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %194 = buffer %191#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer101"} : <i5>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer102"} : <i5>
    %196 = extui %195 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %197 = constant %203 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %198 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer88"} : <>
    %199 = buffer %198, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer89"} : <>
    %200:2 = fork [2] %199 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %201 = constant %200#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %202 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %203 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %204 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %205 = constant %204 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %206 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %207 = constant %206 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %208 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %209 = constant %208 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %210 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %211 = constant %210 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %212 = shli %189#0, %211 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %213 = trunci %212 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %214 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer110"} : <i64>
    %215 = buffer %214, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer111"} : <i64>
    %216 = shli %189#1, %215 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %217 = trunci %216 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %218 = addi %213, %217 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %219 = shli %189#2, %207 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %220 = trunci %219 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %221 = buffer %189#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer97"} : <i64>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer98"} : <i64>
    %223 = buffer %205, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer109"} : <i64>
    %224 = shli %222, %223 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %225 = trunci %224 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %226 = addi %220, %225 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %227 = addi %218, %226 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %228 = buffer %227, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer112"} : <i10>
    %229 = buffer %228, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer113"} : <i10>
    %230 = addi %229, %193 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %231 = buffer %230, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer114"} : <i10>
    %232 = buffer %231, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer115"} : <i10>
    %addressResult_23, %dataResult_24 = store[%232] %183 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %233 = buffer %196, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer103"} : <i6>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer104"} : <i6>
    %235 = buffer %197, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer105"} : <i6>
    %236 = buffer %235, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer106"} : <i6>
    %237 = addi %234, %236 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer116"} : <i6>
    %239 = buffer %238, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer117"} : <i6>
    %240:2 = fork [2] %239 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %241 = trunci %240#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %242 = constant %202 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %243 = cmpi ult, %240#1, %242 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %244 = buffer %243, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer119"} : <i1>
    %245 = buffer %244, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer120"} : <i1>
    %246:5 = fork [5] %245 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %247 = buffer %241, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer118"} : <i5>
    %trueResult_25, %falseResult_26 = cond_br %246#0, %247 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %248 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer90"} : <i5>
    %249 = buffer %248, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer91"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %246#3, %249 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %250 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer92"} : <i5>
    %251 = buffer %250, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer93"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %246#1, %251 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %246#2, %186#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %252 = buffer %200#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer107"} : <>
    %253 = buffer %252, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer108"} : <>
    %254 = buffer %246#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer121"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %254, %253 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %255 = buffer %falseResult_28, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer130"} : <i5>
    %256 = buffer %255, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer131"} : <i5>
    %257 = extui %256 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %258 = constant %262 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %259 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer132"} : <>
    %260 = buffer %259, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer133"} : <>
    %261 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %262 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %263 = addi %257, %258 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %264 = buffer %263, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer135"} : <i6>
    %265:2 = fork [2] %264 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %266 = trunci %265#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %267 = constant %261 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %268 = buffer %267, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer137"} : <i6>
    %269 = cmpi ult, %265#1, %268 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %270:2 = fork [2] %269 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %271 = buffer %266, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer136"} : <i5>
    %272 = buffer %270#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer138"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %272, %271 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %273 = buffer %260, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer134"} : <>
    %trueResult_37, %falseResult_38 = cond_br %270#1, %273 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %274:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

