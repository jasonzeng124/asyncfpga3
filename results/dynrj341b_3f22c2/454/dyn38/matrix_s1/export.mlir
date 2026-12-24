module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [3 : ui32], "1" = [3 : ui32, 4 : ui32, 2 : ui32], "2" = [3 : ui32], "3" = [2 : ui32, 3 : ui32, 4 : ui32, 5 : ui32, 1 : ui32]}>, resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%145, %addressResult_27, %dataResult_28) %183#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %183#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %183#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4:3 = fork [3] %3 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %5:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %6 = constant %5#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %7 = extui %6 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %8 = mux %13#2 [%7, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %10 = mux %13#3 [%4#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %13#0 [%4#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %12 = mux %13#1 [%4#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%5#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %13:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %14:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %17 = extui %16#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %18 = extui %16#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %19 = mux %39#2 [%18, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %20:4 = fork [4] %19 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %21 = extui %20#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %22 = extui %20#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %23 = constant %41 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %24 = extui %20#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %25 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %26 = buffer %39#4, bufferType = FIFO_BREAK_NONE, numSlots = 8, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %27 = mux %26 [%17, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %28 = mux %39#5 [%10, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %29 = mux %39#0 [%11, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %30:2 = fork [2] %29 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %31 = extui %30#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %32:8 = fork [8] %31 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %33 = mux %39#1 [%12, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %39#6 [%9#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %39#3 [%9#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %36:3 = fork [3] %35 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %37 = trunci %36#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %38 = trunci %36#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%14#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %39:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %41 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %44 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %45:4 = fork [4] %44 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %46 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %47 = constant %46 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %48:4 = fork [4] %47 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %49 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %51:4 = fork [4] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %54:4 = fork [4] %53 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %55 = shli %32#0, %54#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %56 = trunci %55 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %57 = shli %32#1, %51#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %59 = addi %56, %58 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %60 = shli %32#2, %48#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %61 = trunci %60 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %62 = shli %32#3, %45#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %63 = trunci %62 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %64 = addi %61, %63 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %65 = addi %59, %64 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %66 = addi %65, %21 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%66] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %67 = extui %20#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %68:4 = fork [4] %67 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %69 = shli %68#3, %54#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %70 = trunci %69 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %71 = shli %68#2, %51#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %73 = addi %70, %72 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %74 = shli %68#1, %48#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %76 = shli %68#0, %45#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %80 = addi %79, %37 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%80] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %81 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %82 = buffer %27, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %83 = buffer %82, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %84 = buffer %83, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %85 = addi %84, %81 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %86 = addi %24, %25 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %87:2 = fork [2] %86 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %88 = extui %87#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %89 = shli %32#4, %54#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %91 = shli %32#5, %51#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %93 = addi %90, %92 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %94 = shli %32#6, %48#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %95 = trunci %94 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %96 = shli %32#7, %45#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %98 = addi %95, %97 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %99 = addi %93, %98 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %100 = addi %99, %88 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%100] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %101 = extui %87#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %102:4 = fork [4] %101 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %103 = shli %102#3, %54#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %104 = trunci %103 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %105 = shli %102#2, %51#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %107 = addi %104, %106 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %108 = shli %102#1, %48#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %109 = trunci %108 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %110 = shli %102#0, %45#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %112 = addi %109, %111 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %113 = addi %107, %112 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %114 = addi %113, %38 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%114] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %115 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %116 = addi %85, %115 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %117 = buffer %22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i6>
    %118 = buffer %117, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i6>
    %119 = addi %118, %23 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %120 = buffer %119, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i6>
    %121:2 = fork [2] %120 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %122 = trunci %121#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %123 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %124 = cmpi ult, %121#1, %123 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %125:8 = fork [8] %124 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %125#0, %122 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %126 = buffer %125#3, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %126, %116 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %127 = buffer %28, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %128 = buffer %127, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %125#4, %128 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %129 = buffer %30#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %130 = buffer %129, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %125#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %131 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %132 = buffer %131, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %125#2, %132 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %133 = buffer %34, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %134 = buffer %133, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %125#5, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %135 = buffer %36#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %136 = buffer %135, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %125#7, %136 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %137 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %138 = buffer %137, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_25, %falseResult_26 = cond_br %125#6, %138 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %139:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %140 = extui %139#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %141:4 = fork [4] %140 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %142:2 = fork [2] %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %143 = trunci %142#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %144:2 = fork [2] %falseResult_26 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %145 = constant %144#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %146 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %147 = constant %146 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %148 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %149 = constant %148 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %150 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %151 = constant %150 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %152 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %153 = constant %152 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %154 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %155 = constant %154 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %156 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %157 = constant %156 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %158 = shli %141#0, %157 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %159 = trunci %158 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %160 = shli %141#1, %155 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %161 = trunci %160 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %162 = addi %159, %161 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %163 = shli %141#2, %153 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %164 = trunci %163 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %165 = shli %141#3, %151 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %166 = trunci %165 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %167 = addi %164, %166 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %168 = addi %162, %167 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %169 = addi %168, %143 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %170 = buffer %169, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i10>
    %addressResult_27, %dataResult_28 = store[%170] %falseResult_14 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %171 = addi %142#1, %149 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %172:2 = fork [2] %171 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %173 = cmpi ne, %172#1, %147 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %174:5 = fork [5] %173 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %174#4, %172#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %174#3, %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_33, %falseResult_34 = cond_br %174#0, %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %174#1, %139#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %174#2, %144#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %175 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %176 = constant %175 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %177 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %178 = constant %177 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %179 = addi %falseResult_32, %178 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %180:2 = fork [2] %179 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %181 = cmpi ne, %180#1, %176 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %182:2 = fork [2] %181 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %182#1, %180#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %trueResult_41, %falseResult_42 = cond_br %182#0, %falseResult_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %183:3 = fork [3] %falseResult_42 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

