module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%178, %addressResult_23, %dataResult_24) %239#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %239#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %239#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = buffer %trueResult_35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer105"} : <i5>
    %4 = mux %index [%2, %3] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer96"} : <i5>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %7 = buffer %trueResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer106"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer107"} : <>
    %result, %index = control_merge [%0#2, %8]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer97"} : <i1>
    %12 = extui %11 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %13 = buffer %trueResult_25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer94"} : <i5>
    %14 = mux %27#3 [%12, %13] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer59"} : <i5>
    %16 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer60"} : <i5>
    %17:2 = fork [2] %16 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %18 = buffer %27#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer66"} : <i1>
    %19 = buffer %trueResult_27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer95"} : <i5>
    %20 = buffer %6#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer98"} : <i5>
    %21 = mux %18 [%20, %19] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %22 = mux %27#0 [%6#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %23 = buffer %6#1, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer99"} : <i5>
    %24 = mux %27#1 [%23, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%9#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %25 = buffer %index_4, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer64"} : <i1>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer65"} : <i1>
    %27:4 = fork [4] %26 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %28:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %29 = constant %28#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer69"} : <i1>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %33 = extui %31#0 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %34 = buffer %21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer61"} : <i5>
    %35 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer62"} : <i5>
    %36 = buffer %35, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer63"} : <i5>
    %37 = buffer %28#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer67"} : <>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer68"} : <>
    %39 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer51"} : <i5>
    %40 = mux %79#5 [%33, %39] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %41:3 = fork [3] %40 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %42 = buffer %41#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %43 = buffer %42, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %44 = buffer %43, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i5>
    %45 = extui %44 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %46 = buffer %41#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i5>
    %47 = buffer %46, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i5>
    %48 = extui %47 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %49 = constant %81 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %50 = buffer %79#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i1>
    %51 = buffer %50, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i1>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i1>
    %53 = buffer %32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer70"} : <i32>
    %54 = mux %52 [%53, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %55 = buffer %79#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i1>
    %56 = buffer %trueResult_11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer52"} : <i5>
    %57 = mux %55 [%34, %56] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %58 = buffer %79#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %59 = buffer %trueResult_13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer53"} : <i5>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer54"} : <i5>
    %61 = mux %58 [%36, %60] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %62:2 = fork [2] %61 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %63 = extui %62#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %65 = buffer %trueResult_15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer55"} : <i5>
    %66 = buffer %24, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer71"} : <i5>
    %67 = mux %79#1 [%66, %65] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %68 = buffer %79#4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i1>
    %69 = buffer %trueResult_17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer56"} : <i5>
    %70 = mux %68 [%17#1, %69] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %71 = buffer %79#3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i1>
    %72 = buffer %trueResult_19, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer57"} : <i5>
    %73 = mux %71 [%17#0, %72] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %74 = buffer %73, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %75 = buffer %74, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i5>
    %76:2 = fork [2] %75 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %77 = extui %76#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %78 = buffer %trueResult_21, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer58"} : <>
    %result_5, %index_6 = control_merge [%38, %78]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %79:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %80 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %81 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %82 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %83 = constant %82 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %85 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %86 = constant %85 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %88 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %89 = constant %88 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %90:2 = fork [2] %89 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %91 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %92 = constant %91 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %93:2 = fork [2] %92 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %94 = shli %64#0, %93#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %96 = buffer %64#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i64>
    %97 = buffer %90#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i64>
    %98 = shli %96, %97 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %99 = trunci %98 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %100 = buffer %95, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i10>
    %101 = buffer %100, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i10>
    %102 = addi %101, %99 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %103 = shli %64#2, %87#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %105 = shli %64#3, %84#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %106 = buffer %105, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i64>
    %107 = buffer %106, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i64>
    %108 = trunci %107 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %109 = buffer %104, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i10>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i10>
    %111 = addi %110, %108 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %112 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i10>
    %113 = buffer %112, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <i10>
    %114 = addi %113, %111 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %115 = buffer %114, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i10>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i10>
    %117 = addi %116, %45 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%117] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %118 = buffer %41#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i5>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i5>
    %120 = extui %119 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %121:4 = fork [4] %120 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %122 = shli %121#3, %93#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %123 = trunci %122 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %124 = shli %121#2, %90#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %125 = trunci %124 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %127 = shli %121#1, %87#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %128 = trunci %127 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %129 = shli %121#0, %84#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %130 = trunci %129 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %131 = addi %128, %130 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %132 = buffer %126, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i10>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i10>
    %134 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i10>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i10>
    %136 = addi %133, %135 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %137 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i10>
    %138 = addi %136, %137 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %139 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i10>
    %140 = buffer %139, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i10>
    %addressResult_7, %dataResult_8 = load[%140] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %141 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %142 = buffer %54, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %144 = addi %143, %141 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %145 = buffer %48, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i6>
    %146 = addi %145, %49 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %147 = buffer %146, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer45"} : <i6>
    %148:2 = fork [2] %147 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %149 = buffer %148#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer46"} : <i6>
    %150 = trunci %149 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %151 = constant %80 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %152 = cmpi ult, %148#1, %151 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %153 = buffer %152, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer47"} : <i1>
    %154:8 = fork [8] %153 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %154#0, %150 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %155 = buffer %144, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i32>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer44"} : <i32>
    %157 = buffer %154#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer48"} : <i1>
    %158 = buffer %157, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer49"} : <i1>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer50"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %159, %156 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %160 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %154#3, %160 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %trueResult_13, %falseResult_14 = cond_br %154#1, %62#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %161 = buffer %67, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %154#2, %161 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %162 = buffer %70, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %163 = buffer %162, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %154#5, %163 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %154#4, %76#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %164 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <>
    %trueResult_21, %falseResult_22 = cond_br %154#7, %164 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %165 = buffer %falseResult_12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer72"} : <i5>
    %166 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer78"} : <i5>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer79"} : <i5>
    %168:2 = fork [2] %167 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %169 = extui %168#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %170:4 = fork [4] %169 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %171 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer73"} : <i5>
    %172:2 = fork [2] %171 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %173 = extui %172#0 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %174 = extui %172#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %175 = constant %180 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %176 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer81"} : <>
    %177:2 = fork [2] %176 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %178 = constant %177#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %179 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %180 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %181 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %182 = constant %181 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %183 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %184 = constant %183 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %185 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %186 = constant %185 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %187 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %188 = constant %187 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %189 = shli %170#0, %188 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %190 = trunci %189 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %191 = shli %170#1, %186 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %192 = trunci %191 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %193 = addi %190, %192 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %194 = shli %170#2, %184 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %195 = trunci %194 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %196 = shli %170#3, %182 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %197 = trunci %196 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %199 = buffer %193, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer82"} : <i10>
    %200 = buffer %199, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer83"} : <i10>
    %201 = buffer %198, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer84"} : <i10>
    %202 = addi %200, %201 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %203 = buffer %173, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer80"} : <i10>
    %204 = buffer %202, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer85"} : <i10>
    %205 = addi %204, %203 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %206 = buffer %205, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer86"} : <i10>
    %207 = buffer %206, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer87"} : <i10>
    %208 = buffer %207, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer88"} : <i10>
    %addressResult_23, %dataResult_24 = store[%208] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %209 = addi %174, %175 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %210 = buffer %209, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer89"} : <i6>
    %211:2 = fork [2] %210 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %212 = buffer %211#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer90"} : <i6>
    %213 = trunci %212 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %214 = constant %179 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %215 = cmpi ult, %211#1, %214 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %216 = buffer %215, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer91"} : <i1>
    %217 = buffer %216, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer92"} : <i1>
    %218:5 = fork [5] %217 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %218#0, %213 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %219 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer74"} : <i5>
    %220 = buffer %219, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer75"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %218#3, %220 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %221 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer76"} : <i5>
    %222 = buffer %221, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer77"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %218#1, %222 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %trueResult_31, %falseResult_32 = cond_br %218#2, %168#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %223 = buffer %218#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer93"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %223, %177#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %224 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %225 = constant %228 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %226 = buffer %falseResult_34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer100"} : <>
    %227 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %228 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %229 = addi %224, %225 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %230:2 = fork [2] %229 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %231 = trunci %230#0 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %232 = constant %227 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %233 = buffer %230#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer101"} : <i6>
    %234 = buffer %233, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer102"} : <i6>
    %235 = cmpi ult, %234, %232 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %236:2 = fork [2] %235 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %237 = buffer %231, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer103"} : <i5>
    %238 = buffer %237, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer104"} : <i5>
    %trueResult_35, %falseResult_36 = cond_br %236#0, %238 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %236#1, %226 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %239:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

