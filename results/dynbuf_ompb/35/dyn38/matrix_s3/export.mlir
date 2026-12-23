module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%161, %addressResult_27, %dataResult_28) %210#2 {connectedBlocks = [4 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %210#1 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %210#0 {connectedBlocks = [3 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %3 = mux %index [%2, %trueResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %5 = buffer %4, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <>
    %8 = buffer %7, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %10 = constant %9#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %11 = extui %10 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %12 = mux %19#2 [%11, %trueResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer4"} : <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer5"} : <i32>
    %15:2 = fork [2] %14 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %16 = mux %19#3 [%6#2, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %19#0 [%6#0, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %19#1 [%6#1, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%9#1, %trueResult_37]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %19:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %20 = buffer %result_3, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer12"} : <>
    %21 = buffer %20, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer13"} : <>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %23 = constant %22#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %26 = extui %24#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %27 = buffer %16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %28 = buffer %27, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    %29 = buffer %17, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %30 = buffer %29, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    %31 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer10"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer11"} : <i32>
    %33 = mux %58#2 [%26, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i5>
    %35 = buffer %34, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <i5>
    %36:4 = fork [4] %35 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %37 = extui %36#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %38 = extui %36#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %39 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %40 = extui %36#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %41 = constant %61 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %42 = mux %58#4 [%25, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %58#5 [%28, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44 = mux %58#0 [%30, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %45 = buffer %44, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer20"} : <i32>
    %46 = buffer %45, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer21"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %48 = extui %47#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %49:8 = fork [8] %48 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %50 = mux %58#1 [%32, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %51 = mux %58#6 [%15#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %52 = mux %58#3 [%15#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = buffer %52, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer26"} : <i32>
    %54 = buffer %53, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer27"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %56 = trunci %55#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %57 = trunci %55#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%22#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %58:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %61 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %72 = constant %71 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %73:4 = fork [4] %72 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %74 = shli %49#0, %73#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %76 = shli %49#1, %70#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %79 = shli %49#2, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %80 = trunci %79 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %81 = shli %49#3, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %83 = addi %80, %82 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %84 = addi %78, %83 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %85 = addi %84, %37 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%85] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %86 = extui %36#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %87:4 = fork [4] %86 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %88 = shli %87#3, %73#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %89 = trunci %88 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %90 = shli %87#2, %70#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %91 = trunci %90 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %92 = addi %89, %91 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %93 = shli %87#1, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %95 = shli %87#0, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %96 = trunci %95 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %97 = addi %94, %96 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %98 = addi %92, %97 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %99 = addi %98, %56 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%99] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %100 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %101 = buffer %42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <i32>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i32>
    %103 = addi %102, %100 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %104 = addi %40, %41 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %105:2 = fork [2] %104 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %106 = extui %105#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %107 = shli %49#4, %73#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %108 = trunci %107 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %109 = shli %49#5, %70#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %110 = trunci %109 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %111 = addi %108, %110 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %112 = shli %49#6, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %113 = trunci %112 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %114 = shli %49#7, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %115 = trunci %114 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %116 = addi %113, %115 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %117 = addi %111, %116 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %118 = addi %117, %106 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%118] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %119 = extui %105#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %120:4 = fork [4] %119 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %121 = shli %120#3, %73#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %122 = trunci %121 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %123 = shli %120#2, %70#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %124 = trunci %123 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %125 = addi %122, %124 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %126 = shli %120#1, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %127 = trunci %126 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %128 = shli %120#0, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %129 = trunci %128 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %130 = addi %127, %129 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %131 = addi %125, %130 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %132 = addi %131, %57 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%132] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %133 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %134 = addi %103, %133 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %135 = addi %38, %39 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %136:2 = fork [2] %135 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %137 = trunci %136#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %138 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %139 = cmpi ult, %136#1, %138 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %140:8 = fork [8] %139 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %140#0, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %140#3, %134 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %141 = buffer %43, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i32>
    %142 = buffer %141, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer19"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %140#4, %142 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %140#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %143 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer22"} : <i32>
    %144 = buffer %143, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer23"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %140#2, %144 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %145 = buffer %51, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer24"} : <i32>
    %146 = buffer %145, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer25"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %140#5, %146 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %140#7, %55#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %147 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer28"} : <>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer29"} : <>
    %trueResult_25, %falseResult_26 = cond_br %140#6, %148 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %149 = buffer %falseResult_20, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer36"} : <i32>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer37"} : <i32>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %152 = extui %151#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %153:4 = fork [4] %152 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %154 = buffer %falseResult_22, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer38"} : <i32>
    %155 = buffer %154, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer39"} : <i32>
    %156:2 = fork [2] %155 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %157 = trunci %156#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %158 = buffer %falseResult_26, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer40"} : <>
    %159 = buffer %158, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer41"} : <>
    %160:2 = fork [2] %159 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %161 = constant %160#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %162 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %163 = constant %162 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %164 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %165 = constant %164 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %166 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %167 = constant %166 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %168 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %169 = constant %168 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %170 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %171 = constant %170 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %172 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %173 = constant %172 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %174 = shli %153#0, %173 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %175 = trunci %174 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %176 = shli %153#1, %171 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %177 = trunci %176 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %178 = addi %175, %177 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %179 = shli %153#2, %169 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %180 = trunci %179 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %181 = shli %153#3, %167 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %182 = trunci %181 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %183 = addi %180, %182 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %184 = addi %178, %183 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %185 = addi %184, %157 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %186 = buffer %falseResult_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer30"} : <i32>
    %187 = buffer %186, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer31"} : <i32>
    %addressResult_27, %dataResult_28 = store[%185] %187 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %188 = addi %156#1, %165 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %189:2 = fork [2] %188 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %190 = cmpi ne, %189#1, %163 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %191:5 = fork [5] %190 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_29, %falseResult_30 = cond_br %191#4, %189#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_30 {handshake.name = "sink3"} : <i32>
    %192 = buffer %falseResult_16, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer32"} : <i32>
    %193 = buffer %192, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer33"} : <i32>
    %trueResult_31, %falseResult_32 = cond_br %191#3, %193 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %194 = buffer %falseResult_18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 4 : ui32, handshake.name = "buffer34"} : <i32>
    %195 = buffer %194, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer35"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %191#0, %195 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_34 {handshake.name = "sink4"} : <i32>
    %trueResult_35, %falseResult_36 = cond_br %191#1, %151#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink5"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %191#2, %160#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %196 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %197 = constant %196 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %198 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %199 = constant %198 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %200 = buffer %falseResult_32, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer42"} : <i32>
    %201 = buffer %200, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer43"} : <i32>
    %202 = addi %201, %199 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %203:2 = fork [2] %202 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %204 = cmpi ne, %203#1, %197 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %205:2 = fork [2] %204 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_39, %falseResult_40 = cond_br %205#1, %203#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_40 {handshake.name = "sink7"} : <i32>
    %206 = buffer %falseResult_38, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 5 : ui32, handshake.name = "buffer44"} : <>
    %207 = buffer %206, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 5 : ui32, handshake.name = "buffer45"} : <>
    %trueResult_41, %falseResult_42 = cond_br %205#0, %207 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %208 = buffer %falseResult_42, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 6 : ui32, handshake.name = "buffer46"} : <>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 6 : ui32, handshake.name = "buffer47"} : <>
    %210:3 = fork [3] %209 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

