module {
  handshake.func @while_loop_3(%arg0: memref<100xi32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, %arg3: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>) attributes {argNames = ["a", "bound", "a_start", "start"], handshake.cfdfcThroughput = #handshake<cfdfcThroughput {}>, handshake.cfdfcToBBList = #handshake<cfdfcToBBList {"0" = [1 : ui32]}>, resNames = ["a_end", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg0 : memref<100xi32>] %arg2 (%159, %addressResult, %dataResult) %158#1 {connectedBlocks = [2 : i32], handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "2": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "3": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00, "4": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i7>, !handshake.channel<i32>) -> ()
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = extui %1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %3 = buffer %trueResult, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer72"} : <i32>
    %4 = buffer %3, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer73"} : <i32>
    %5 = mux %14#0 [%2, %4] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = buffer %5, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %7:11 = fork [11] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %8 = mux %14#1 [%arg1, %trueResult_0] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %9 = buffer %8, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %11:9 = fork [9] %10 {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i32>
    %result, %index = control_merge [%0#2, %trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %12 = buffer %index, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer8"} : <i1>
    %13 = buffer %12, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer9"} : <i1>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %19 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %20 = constant %19 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %21 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %22 = constant %21 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source4"} : <>
    %24 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 5 : i32} : <>, <i32>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = 6 : i32} : <>, <i32>
    %27 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %28 = constant %27 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 7 : i32} : <>, <i32>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 8 : i32} : <>, <i32>
    %31 = muli %7#9, %7#10 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = buffer %31, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer10"} : <i32>
    %33 = cmpi slt, %32, %11#8 {handshake.bb = 1 : ui32, handshake.name = "cmpi0"} : <i32>
    %34 = buffer %33, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer11"} : <i1>
    %35:3 = fork [3] %34 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %36 = addi %7#8, %16 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %37 = buffer %36, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer12"} : <i32>
    %38 = buffer %37, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer13"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %40 = muli %39#2, %39#3 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %41 = cmpi slt, %40, %11#7 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %42 = buffer %7#7, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %43 = addi %42, %18 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %45 = buffer %7#6, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %46 = select %35#2[%39#1, %45] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %47 = buffer %39#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer14"} : <i32>
    %48 = select %35#1[%44#3, %47] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %49 = buffer %41, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer15"} : <i1>
    %50 = andi %35#0, %49 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %51 = buffer %50, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer24"} : <i1>
    %52 = buffer %51, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer25"} : <i1>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %54 = buffer %44#1, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer18"} : <i32>
    %55 = buffer %44#2, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer19"} : <i32>
    %56 = muli %54, %55 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %57 = cmpi slt, %56, %11#6 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %58 = addi %7#5, %20 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %59 = buffer %58, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer28"} : <i32>
    %60 = buffer %59, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer29"} : <i32>
    %61:4 = fork [4] %60 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %62 = buffer %44#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer16"} : <i32>
    %63 = buffer %62, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer17"} : <i32>
    %64 = buffer %46, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer20"} : <i32>
    %65 = buffer %64, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer21"} : <i32>
    %66 = select %53#2[%63, %65] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %67 = buffer %48, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer22"} : <i32>
    %68 = buffer %67, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer23"} : <i32>
    %69 = select %53#1[%61#3, %68] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %70 = buffer %57, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer26"} : <i1>
    %71 = buffer %70, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer27"} : <i1>
    %72 = andi %53#0, %71 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %73:3 = fork [3] %72 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %74 = muli %61#1, %61#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %75 = cmpi slt, %74, %11#5 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %76 = addi %7#4, %22 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %77 = buffer %76, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer32"} : <i32>
    %78 = buffer %77, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer33"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i32>
    %80 = select %73#2[%61#0, %66] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %81 = select %73#1[%79#3, %69] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %82 = buffer %75, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer30"} : <i1>
    %83 = buffer %82, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer31"} : <i1>
    %84 = andi %73#0, %83 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %85 = buffer %84, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer38"} : <i1>
    %86 = buffer %85, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer39"} : <i1>
    %87:3 = fork [3] %86 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i1>
    %88 = muli %79#1, %79#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %89 = cmpi slt, %88, %11#4 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %90 = addi %7#3, %24 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %91 = buffer %90, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer43"} : <i32>
    %92 = buffer %91, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer44"} : <i32>
    %93:4 = fork [4] %92 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %94 = buffer %80, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer34"} : <i32>
    %95 = buffer %94, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer35"} : <i32>
    %96 = select %87#2[%79#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %97 = buffer %81, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer36"} : <i32>
    %98 = buffer %97, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer37"} : <i32>
    %99 = select %87#1[%93#3, %98] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %100 = buffer %87#0, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer40"} : <i1>
    %101 = buffer %89, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer41"} : <i1>
    %102 = buffer %101, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer42"} : <i1>
    %103 = andi %100, %102 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %104 = buffer %103, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer47"} : <i1>
    %105:3 = fork [3] %104 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %106 = muli %93#1, %93#2 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %107 = cmpi slt, %106, %11#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %108 = addi %7#2, %26 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %109 = buffer %108, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer50"} : <i32>
    %110 = buffer %109, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer51"} : <i32>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %112 = select %105#2[%93#0, %96] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %113 = buffer %99, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer45"} : <i32>
    %114 = buffer %113, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer46"} : <i32>
    %115 = buffer %105#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer48"} : <i1>
    %116 = select %115[%111#3, %114] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %117 = buffer %107, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer49"} : <i1>
    %118 = andi %105#0, %117 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %119 = buffer %118, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer54"} : <i1>
    %120 = buffer %119, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer55"} : <i1>
    %121:3 = fork [3] %120 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i1>
    %122 = muli %111#1, %111#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %123 = cmpi slt, %122, %11#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %124 = addi %7#1, %28 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %125 = buffer %124, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer58"} : <i32>
    %126 = buffer %125, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer59"} : <i32>
    %127:4 = fork [4] %126 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %128 = buffer %112, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer52"} : <i32>
    %129 = buffer %128, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer53"} : <i32>
    %130 = select %121#2[%111#0, %129] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %131 = select %121#1[%127#3, %116] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %132 = buffer %123, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer56"} : <i1>
    %133 = buffer %132, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer57"} : <i1>
    %134 = andi %121#0, %133 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %135:3 = fork [3] %134 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %136 = muli %127#1, %127#2 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %137 = cmpi slt, %136, %11#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %138 = addi %7#0, %30 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %139 = select %135#2[%127#0, %130] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %140 = buffer %131, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer60"} : <i32>
    %141 = buffer %140, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer61"} : <i32>
    %142 = buffer %135#1, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer62"} : <i1>
    %143 = buffer %142, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer63"} : <i1>
    %144 = buffer %138, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer66"} : <i32>
    %145 = buffer %144, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer67"} : <i32>
    %146 = select %143[%145, %141] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %147 = buffer %137, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer64"} : <i1>
    %148 = buffer %147, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer65"} : <i1>
    %149 = andi %135#0, %148 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %150 = buffer %149, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer69"} : <i1>
    %151 = buffer %150, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer70"} : <i1>
    %152:4 = fork [4] %151 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %trueResult, %falseResult = cond_br %152#3, %146 {handshake.bb = 1 : ui32, handshake.name = "cond_br1"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %153 = buffer %11#0, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %154 = buffer %152#2, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer71"} : <i1>
    %trueResult_0, %falseResult_1 = cond_br %154, %153 {handshake.bb = 1 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %155 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %156 = buffer %155, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_2, %falseResult_3 = cond_br %152#1, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %157 = buffer %139, bufferType = FIFO_BREAK_NONE, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer68"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %152#0, %157 {handshake.bb = 1 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %158:3 = fork [3] %falseResult_3 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <>
    %159 = constant %158#2 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %160 = buffer %158#0, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer74"} : <>
    %161 = constant %160 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = 0 : i7} : <>, <i7>
    %addressResult, %dataResult = store[%161] %falseResult_5 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store0"} : <i7>, <i32>, <i7>, <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %memEnd, %0#1 : <>, <>
  }
}

