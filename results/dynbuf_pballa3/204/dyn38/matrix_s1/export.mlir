module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {"0" = 5.000000e-01 : f64, "1" = 5.000000e-01 : f64, "2" = 5.000000e-01 : f64, "3" = 2.500000e-01 : f64, "4" = 0.14285713999999999 : f64}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32], "2" = [3 : ui32], "3" = [3 : ui32, 4 : ui32, 2 : ui32], "4" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%140, %addressResult_23, %dataResult_24) %193#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7) %193#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_1, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult) %193#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i5>
    %3 = mux %index [%2, %trueResult_35] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i5>, <i5>] to <i5>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i5>
    %5:3 = fork [3] %4 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i5>
    %6 = buffer %trueResult_37, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <>
    %result, %index = control_merge [%0#2, %6]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = extui %8 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i1> to <i5>
    %10 = buffer %5#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i5>
    %11 = mux %18#3 [%9, %trueResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i5>, <i5>] to <i5>
    %12 = buffer %11, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer2"} : <i5>
    %13:2 = fork [2] %12 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i5>
    %14 = mux %18#2 [%5#2, %trueResult_27] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i5>, <i5>] to <i5>
    %15 = mux %18#0 [%5#0, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %16 = buffer %18#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i1>
    %17 = mux %16 [%10, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i5>, <i5>] to <i5>
    %result_3, %index_4 = control_merge [%7#1, %trueResult_33]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %18:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %19:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %20 = constant %19#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %21:2 = fork [2] %20 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %22 = extui %21#1 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %23 = buffer %21#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i1>
    %24 = extui %23 {handshake.bb = 3 : ui32, handshake.name = "extui9"} : <i1> to <i5>
    %25 = buffer %14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i5>
    %26 = buffer %25, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i5>
    %27 = buffer %15, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i5>
    %28 = buffer %17, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i5>
    %29 = buffer %13#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer3"} : <i5>
    %30 = buffer %19#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <>
    %31 = mux %58#5 [%24, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %33:3 = fork [3] %32 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %34 = buffer %33#0, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %35 = extui %34 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i5> to <i10>
    %36 = extui %33#1 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i5> to <i6>
    %37 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i6} : <>, <i6>
    %38 = buffer %22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %39 = buffer %58#6, bufferType = FIFO_BREAK_NONE, numSlots = 3, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer32"} : <i1>
    %40 = mux %39 [%38, %trueResult_9] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %58#2 [%26, %trueResult_11] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i5>, <i5>] to <i5>
    %42 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i5>
    %43 = mux %58#0 [%42, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i5>, <i5>] to <i5>
    %44 = buffer %43, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i5>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i5>
    %46:2 = fork [2] %45 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i5>
    %47 = extui %46#1 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i64>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %49 = mux %58#1 [%28, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i5>, <i5>] to <i5>
    %50 = buffer %58#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer31"} : <i1>
    %51 = mux %50 [%29, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i5>, <i5>] to <i5>
    %52 = buffer %13#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i5>
    %53 = mux %58#3 [%52, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i5>, <i5>] to <i5>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <i5>
    %55 = buffer %54, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <i5>
    %56:2 = fork [2] %55 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i5>
    %57 = extui %56#0 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i10>
    %result_5, %index_6 = control_merge [%30, %trueResult_21]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %62 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 4 : i64} : <>, <i64>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i64} : <>, <i64>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %67 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %68 = constant %67 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 2 : i64} : <>, <i64>
    %69:2 = fork [2] %68 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 1 : i64} : <>, <i64>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %73 = shli %48#0, %72#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %75 = shli %48#1, %69#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i10>
    %78 = shli %48#2, %66#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %80 = shli %48#3, %63#1 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %81 = trunci %80 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %82 = addi %79, %81 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i10>
    %83 = buffer %77, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer33"} : <i10>
    %84 = buffer %82, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer34"} : <i10>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i10>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer35"} : <i10>
    %87 = addi %86, %35 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%87] %outputs_1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %88 = extui %33#2 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %89:4 = fork [4] %88 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %90 = shli %89#3, %72#0 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %91 = trunci %90 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %92 = shli %89#2, %69#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %93 = trunci %92 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i10>
    %95 = shli %89#1, %66#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %97 = shli %89#0, %63#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %98 = trunci %97 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %100 = buffer %94, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer36"} : <i10>
    %101 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer37"} : <i10>
    %102 = addi %100, %101 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %103 = buffer %102, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer38"} : <i10>
    %104 = addi %103, %57 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%104] %outputs {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %105 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %106 = buffer %40, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %107 = buffer %106, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %108 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %109 = addi %108, %105 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %110 = addi %36, %37 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %112 = trunci %111#0 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i6> to <i5>
    %113 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 30 : i6} : <>, <i6>
    %114 = buffer %111#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer39"} : <i6>
    %115 = cmpi ult, %114, %113 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %116 = buffer %115, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer41"} : <i1>
    %117:8 = fork [8] %116 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i1>
    %118 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer40"} : <i5>
    %trueResult, %falseResult = cond_br %117#0, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %119 = buffer %117#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer42"} : <i1>
    %120 = buffer %119, bufferType = FIFO_BREAK_NONE, numSlots = 2, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer43"} : <i1>
    %trueResult_9, %falseResult_10 = cond_br %120, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %121 = buffer %41, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i5>
    %122 = buffer %121, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i5>
    %trueResult_11, %falseResult_12 = cond_br %117#3, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i5>
    %123 = buffer %46#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %117#1, %123 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i5>
    %124 = buffer %49, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i5>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i5>
    %trueResult_15, %falseResult_16 = cond_br %117#2, %125 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i5>
    %126 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i5>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i5>
    %trueResult_17, %falseResult_18 = cond_br %117#5, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i5>
    %trueResult_19, %falseResult_20 = cond_br %117#4, %56#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i5>
    sink %falseResult_20 {handshake.name = "sink1"} : <i5>
    %128 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer30"} : <>
    %trueResult_21, %falseResult_22 = cond_br %117#7, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %129:2 = fork [2] %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i5>
    %130 = extui %129#1 {handshake.bb = 4 : ui32, handshake.name = "extui14"} : <i5> to <i64>
    %131:4 = fork [4] %130 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i64>
    %132:2 = fork [2] %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i5>
    %133 = buffer %132#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer48"} : <i5>
    %134 = buffer %133, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer49"} : <i5>
    %135 = extui %134 {handshake.bb = 4 : ui32, handshake.name = "extui15"} : <i5> to <i10>
    %136 = extui %132#1 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i5> to <i6>
    %137 = constant %142 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 1 : i6} : <>, <i6>
    %138 = buffer %falseResult_22, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer44"} : <>
    %139:2 = fork [2] %138 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <>
    %140 = constant %139#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %141 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %142 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %143 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %144 = constant %143 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 4 : i64} : <>, <i64>
    %145 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %146 = constant %145 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 3 : i64} : <>, <i64>
    %147 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %148 = constant %147 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 2 : i64} : <>, <i64>
    %149 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %150 = constant %149 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 1 : i64} : <>, <i64>
    %151 = shli %131#0, %150 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %152 = trunci %151 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %153 = shli %131#1, %148 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %154 = trunci %153 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %155 = addi %152, %154 {handshake.bb = 4 : ui32, handshake.name = "addi13"} : <i10>
    %156 = shli %131#2, %146 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %157 = trunci %156 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %158 = shli %131#3, %144 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %159 = trunci %158 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %160 = addi %157, %159 {handshake.bb = 4 : ui32, handshake.name = "addi14"} : <i10>
    %161 = buffer %155, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer50"} : <i10>
    %162 = buffer %160, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer51"} : <i10>
    %163 = addi %161, %162 {handshake.bb = 4 : ui32, handshake.name = "addi15"} : <i10>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer52"} : <i10>
    %165 = addi %164, %135 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_23, %dataResult_24 = store[%165] %falseResult_10 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store2"} : <i10>, <i32>, <i10>, <i32>
    %166 = addi %136, %137 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i6>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer53"} : <i6>
    %168:2 = fork [2] %167 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i6>
    %169 = trunci %168#0 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i6> to <i5>
    %170 = constant %141 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 30 : i6} : <>, <i6>
    %171 = cmpi ult, %168#1, %170 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i6>
    %172:5 = fork [5] %171 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i1>
    %173 = buffer %172#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer54"} : <i1>
    %trueResult_25, %falseResult_26 = cond_br %173, %169 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i5>
    sink %falseResult_26 {handshake.name = "sink3"} : <i5>
    %174 = buffer %falseResult_12, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer45"} : <i5>
    %trueResult_27, %falseResult_28 = cond_br %172#3, %174 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i5>
    %175 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer46"} : <i5>
    %trueResult_29, %falseResult_30 = cond_br %172#1, %175 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i5>
    sink %falseResult_30 {handshake.name = "sink4"} : <i5>
    %176 = buffer %129#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer47"} : <i5>
    %177 = buffer %172#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer55"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %177, %176 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i5>
    sink %falseResult_32 {handshake.name = "sink5"} : <i5>
    %178 = buffer %172#4, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer56"} : <i1>
    %trueResult_33, %falseResult_34 = cond_br %178, %139#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %179 = extui %falseResult_28 {handshake.bb = 5 : ui32, handshake.name = "extui17"} : <i5> to <i6>
    %180 = constant %182 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 1 : i6} : <>, <i6>
    %181 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %182 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %183 = buffer %179, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer57"} : <i6>
    %184 = addi %183, %180 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i6>
    %185 = buffer %184, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer58"} : <i6>
    %186:2 = fork [2] %185 {handshake.bb = 5 : ui32, handshake.name = "fork25"} : <i6>
    %187 = buffer %186#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer59"} : <i6>
    %188 = trunci %187 {handshake.bb = 5 : ui32, handshake.name = "trunci14"} : <i6> to <i5>
    %189 = constant %181 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 30 : i6} : <>, <i6>
    %190 = cmpi ult, %186#1, %189 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i6>
    %191:2 = fork [2] %190 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %192 = buffer %191#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer60"} : <i1>
    %trueResult_35, %falseResult_36 = cond_br %192, %188 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i5>
    sink %falseResult_36 {handshake.name = "sink7"} : <i5>
    %trueResult_37, %falseResult_38 = cond_br %191#1, %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %193:3 = fork [3] %falseResult_38 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

