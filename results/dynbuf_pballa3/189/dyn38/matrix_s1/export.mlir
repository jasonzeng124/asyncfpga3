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
    %19 = mux %41#2 [%18, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %20:4 = fork [4] %19 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %21 = extui %20#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %22 = buffer %20#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer0"} : <i5>
    %23 = buffer %22, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer1"} : <i5>
    %24 = extui %23 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %25 = constant %43 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %26 = extui %20#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %27 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %28 = buffer %41#4, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer17"} : <i1>
    %29 = mux %28 [%17, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %41#5 [%10, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %41#0 [%11, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %32:2 = fork [2] %31 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %33 = extui %32#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %34:8 = fork [8] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %35 = mux %41#1 [%12, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %41#6 [%9#1, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %37 = mux %41#3 [%9#0, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %38:3 = fork [3] %37 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %39 = trunci %38#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %40 = trunci %38#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%14#1, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %41:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %42 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %43 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %45 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %47:4 = fork [4] %46 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %48 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %49 = constant %48 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %50:4 = fork [4] %49 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %51 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %52 = constant %51 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %53:4 = fork [4] %52 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %56:4 = fork [4] %55 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %57 = shli %34#0, %56#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %58 = trunci %57 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %59 = shli %34#1, %53#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %60 = trunci %59 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %61 = addi %58, %60 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %62 = shli %34#2, %50#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %63 = trunci %62 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %64 = shli %34#3, %47#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %65 = trunci %64 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %66 = addi %63, %65 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %67 = addi %61, %66 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %68 = addi %67, %21 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%68] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %69 = extui %20#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %70:4 = fork [4] %69 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %71 = shli %70#3, %56#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %72 = trunci %71 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %73 = shli %70#2, %53#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %75 = addi %72, %74 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %76 = shli %70#1, %50#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %78 = shli %70#0, %47#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %79 = trunci %78 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %80 = addi %77, %79 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %81 = addi %75, %80 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %82 = addi %81, %39 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%82] %outputs#0 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %83 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %84 = buffer %29, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer2"} : <i32>
    %85 = buffer %84, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer3"} : <i32>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer4"} : <i32>
    %87 = addi %86, %83 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %88 = addi %26, %27 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %89:2 = fork [2] %88 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %90 = extui %89#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %91 = shli %34#4, %56#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %92 = trunci %91 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %93 = shli %34#5, %53#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %94 = trunci %93 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %95 = addi %92, %94 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %96 = shli %34#6, %50#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %97 = trunci %96 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %98 = shli %34#7, %47#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %99 = trunci %98 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %100 = addi %97, %99 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %101 = addi %95, %100 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %102 = addi %101, %90 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%102] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %103 = extui %89#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %104:4 = fork [4] %103 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %105 = shli %104#3, %56#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %106 = trunci %105 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %107 = shli %104#2, %53#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %108 = trunci %107 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %110 = shli %104#1, %50#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %111 = trunci %110 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %112 = shli %104#0, %47#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %113 = trunci %112 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %115 = addi %109, %114 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %116 = addi %115, %40 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%116] %outputs#1 {handshake.bb = 3 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %117 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %118 = addi %87, %117 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %119 = addi %24, %25 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %120:2 = fork [2] %119 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %121 = trunci %120#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %122 = constant %42 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %123 = cmpi ult, %120#1, %122 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %124:8 = fork [8] %123 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %124#0, %121 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %125 = buffer %124#3, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer18"} : <i1>
    %trueResult_13, %falseResult_14 = cond_br %125, %118 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %126 = buffer %30, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer5"} : <i32>
    %127 = buffer %126, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer6"} : <i32>
    %trueResult_15, %falseResult_16 = cond_br %124#4, %127 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %128 = buffer %32#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer7"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer8"} : <i32>
    %trueResult_17, %falseResult_18 = cond_br %124#1, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %130 = buffer %35, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer9"} : <i32>
    %131 = buffer %130, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer10"} : <i32>
    %trueResult_19, %falseResult_20 = cond_br %124#2, %131 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %132 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer11"} : <i32>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer12"} : <i32>
    %trueResult_21, %falseResult_22 = cond_br %124#5, %133 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %134 = buffer %38#2, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer13"} : <i32>
    %135 = buffer %134, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer14"} : <i32>
    %trueResult_23, %falseResult_24 = cond_br %124#7, %135 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %136 = buffer %result_5, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 3 : ui32, handshake.name = "buffer15"} : <>
    %137 = buffer %136, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 3 : ui32, handshake.name = "buffer16"} : <>
    %trueResult_25, %falseResult_26 = cond_br %124#6, %137 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %138:2 = fork [2] %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %139 = extui %138#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %140 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer19"} : <i64>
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
    %169 = buffer %143, bufferType = FIFO_BREAK_NONE, numSlots = 4, dvLatency = 0 {handshake.bb = 4 : ui32, handshake.name = "buffer20"} : <i10>
    %170 = addi %168, %169 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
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
    %trueResult_35, %falseResult_36 = cond_br %174#1, %138#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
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

