module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %0:3 = fork [3] %arg8 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%69, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %277#2 {connectedBlocks = [2 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%70, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %277#1 {connectedBlocks = [2 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%71, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %277#0 {connectedBlocks = [2 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i10>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant7", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui18"} : <i1> to <i32>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %5 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %6 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %7 = mux %11#0 [%3, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %8:7 = fork [7] %7 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %9 = mux %11#1 [%4, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = mux %11#2 [%5, %trueResult_54] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%6, %trueResult_56]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %11:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %13 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = false} : <>, <i1>
    %14 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i1>
    %15 = extui %14 {handshake.bb = 2 : ui32, handshake.name = "extui19"} : <i1> to <i5>
    %16 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %17 = br %10 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %18 = br %8#6 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %19 = br %8#0 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i32>
    %20 = br %8#1 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i32>
    %21 = br %8#2 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <i32>
    %22 = br %8#3 {handshake.bb = 1 : ui32, handshake.name = "br13"} : <i32>
    %23 = br %8#4 {handshake.bb = 1 : ui32, handshake.name = "br14"} : <i32>
    %24 = br %8#5 {handshake.bb = 1 : ui32, handshake.name = "br15"} : <i32>
    %25 = br %12#1 {handshake.bb = 1 : ui32, handshake.name = "br16"} : <>
    %26 = mux %67#0 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i5>, <i5>] to <i5>
    %27:8 = fork [8] %26 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i5>
    %28 = extui %27#0 {handshake.bb = 2 : ui32, handshake.name = "extui20"} : <i5> to <i10>
    %29 = extui %27#1 {handshake.bb = 2 : ui32, handshake.name = "extui21"} : <i5> to <i10>
    %30 = extui %27#2 {handshake.bb = 2 : ui32, handshake.name = "extui22"} : <i5> to <i10>
    %31 = extui %27#3 {handshake.bb = 2 : ui32, handshake.name = "extui23"} : <i5> to <i10>
    %32 = extui %27#4 {handshake.bb = 2 : ui32, handshake.name = "extui24"} : <i5> to <i10>
    %33 = extui %27#5 {handshake.bb = 2 : ui32, handshake.name = "extui25"} : <i5> to <i10>
    %34 = extui %27#6 {handshake.bb = 2 : ui32, handshake.name = "extui26"} : <i5> to <i6>
    %35 = constant %73 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 2 : i6} : <>, <i6>
    %36 = extui %27#7 {handshake.bb = 2 : ui32, handshake.name = "extui27"} : <i5> to <i6>
    %37 = constant %74 {handshake.bb = 2 : ui32, handshake.name = "constant21", value = 1 : i6} : <>, <i6>
    %38 = mux %67#7 [%16, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %39:7 = fork [7] %38 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i32>
    %40 = mux %67#8 [%17, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %41:7 = fork [7] %40 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %42 = mux %67#9 [%18, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %43 = mux %67#1 [%19, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <i32>
    %45 = extui %44#1 {handshake.bb = 2 : ui32, handshake.name = "extui28"} : <i32> to <i64>
    %46:8 = fork [8] %45 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i64>
    %47 = mux %67#2 [%20, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %48:2 = fork [2] %47 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <i32>
    %49 = extui %48#1 {handshake.bb = 2 : ui32, handshake.name = "extui29"} : <i32> to <i64>
    %50:8 = fork [8] %49 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i64>
    %51 = mux %67#3 [%21, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %52:2 = fork [2] %51 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %53 = extui %52#1 {handshake.bb = 2 : ui32, handshake.name = "extui30"} : <i32> to <i64>
    %54:8 = fork [8] %53 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i64>
    %55 = mux %67#4 [%22, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %57 = extui %56#1 {handshake.bb = 2 : ui32, handshake.name = "extui31"} : <i32> to <i64>
    %58:8 = fork [8] %57 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i64>
    %59 = mux %67#5 [%23, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %60:2 = fork [2] %59 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %61 = extui %60#1 {handshake.bb = 2 : ui32, handshake.name = "extui32"} : <i32> to <i64>
    %62:8 = fork [8] %61 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i64>
    %63 = mux %67#6 [%24, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %64:2 = fork [2] %63 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %65 = extui %64#1 {handshake.bb = 2 : ui32, handshake.name = "extui33"} : <i32> to <i64>
    %66:8 = fork [8] %65 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i64>
    %result_4, %index_5 = control_merge [%25, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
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
    %90 = shli %46#0, %89#11 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %91 = trunci %90 {handshake.bb = 2 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %92 = shli %46#1, %86#11 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %93 = trunci %92 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %94 = addi %91, %93 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i10>
    %95 = shli %46#2, %83#11 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %96 = trunci %95 {handshake.bb = 2 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %97 = shli %46#3, %80#11 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %98 = trunci %97 {handshake.bb = 2 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %99 = addi %96, %98 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i10>
    %100 = addi %94, %99 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i10>
    %101 = addi %100, %28 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%101] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %102 = subi %dataResult, %39#6 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %103 = muli %102, %41#6 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %104 = shrsi %103, %77#5 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %105 = shli %50#0, %89#10 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %106 = trunci %105 {handshake.bb = 2 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %107 = shli %50#1, %86#10 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %108 = trunci %107 {handshake.bb = 2 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %109 = addi %106, %108 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i10>
    %110 = shli %50#2, %83#10 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %111 = trunci %110 {handshake.bb = 2 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %112 = shli %50#3, %80#10 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %113 = trunci %112 {handshake.bb = 2 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %114 = addi %111, %113 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i10>
    %115 = addi %109, %114 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i10>
    %116 = addi %115, %29 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_6, %dataResult_7 = store[%116] %104 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store1"} : <i10>, <i32>, <i10>, <i32>
    %117 = shli %54#0, %89#9 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %118 = trunci %117 {handshake.bb = 2 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %119 = shli %54#1, %86#9 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %120 = trunci %119 {handshake.bb = 2 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %121 = addi %118, %120 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i10>
    %122 = shli %54#2, %83#9 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %124 = shli %54#3, %80#9 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %125 = trunci %124 {handshake.bb = 2 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %126 = addi %123, %125 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i10>
    %127 = addi %121, %126 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i10>
    %128 = addi %127, %30 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult_8, %dataResult_9 = load[%128] %outputs#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %129 = subi %dataResult_9, %39#5 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %130 = muli %129, %41#5 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %131 = shrsi %130, %77#4 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %132 = shli %58#0, %89#8 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %133 = trunci %132 {handshake.bb = 2 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %134 = shli %58#1, %86#8 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %135 = trunci %134 {handshake.bb = 2 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %136 = addi %133, %135 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i10>
    %137 = shli %58#2, %83#8 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %138 = trunci %137 {handshake.bb = 2 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %139 = shli %58#3, %80#8 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %140 = trunci %139 {handshake.bb = 2 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %141 = addi %138, %140 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i10>
    %142 = addi %136, %141 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i10>
    %143 = addi %142, %31 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i10>
    %addressResult_10, %dataResult_11 = store[%143] %131 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store3"} : <i10>, <i32>, <i10>, <i32>
    %144 = shli %62#0, %89#7 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %145 = trunci %144 {handshake.bb = 2 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %146 = shli %62#1, %86#7 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %148 = addi %145, %147 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i10>
    %149 = shli %62#2, %83#7 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %150 = trunci %149 {handshake.bb = 2 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %151 = shli %62#3, %80#7 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %152 = trunci %151 {handshake.bb = 2 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %153 = addi %150, %152 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i10>
    %154 = addi %148, %153 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i10>
    %155 = addi %154, %32 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_12, %dataResult_13 = load[%155] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load4"} : <i10>, <i32>, <i10>, <i32>
    %156 = subi %dataResult_13, %39#4 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %157 = muli %156, %41#4 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %158 = shrsi %157, %77#3 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %159 = shli %66#0, %89#6 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %160 = trunci %159 {handshake.bb = 2 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %161 = shli %66#1, %86#6 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %162 = trunci %161 {handshake.bb = 2 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %163 = addi %160, %162 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i10>
    %164 = shli %66#2, %83#6 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %165 = trunci %164 {handshake.bb = 2 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %166 = shli %66#3, %80#6 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %167 = trunci %166 {handshake.bb = 2 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %168 = addi %165, %167 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i10>
    %169 = addi %163, %168 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i10>
    %170 = addi %169, %33 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_14, %dataResult_15 = store[%170] %158 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store5"} : <i10>, <i32>, <i10>, <i32>
    %171 = addi %36, %37 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i6>
    %172:6 = fork [6] %171 {handshake.bb = 2 : ui32, handshake.name = "fork26"} : <i6>
    %173 = extui %172#0 {handshake.bb = 2 : ui32, handshake.name = "extui34"} : <i6> to <i10>
    %174 = extui %172#1 {handshake.bb = 2 : ui32, handshake.name = "extui35"} : <i6> to <i10>
    %175 = extui %172#2 {handshake.bb = 2 : ui32, handshake.name = "extui36"} : <i6> to <i10>
    %176 = extui %172#3 {handshake.bb = 2 : ui32, handshake.name = "extui37"} : <i6> to <i10>
    %177 = extui %172#4 {handshake.bb = 2 : ui32, handshake.name = "extui38"} : <i6> to <i10>
    %178 = extui %172#5 {handshake.bb = 2 : ui32, handshake.name = "extui39"} : <i6> to <i10>
    %179 = shli %46#4, %89#5 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %181 = shli %46#5, %86#5 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %182 = trunci %181 {handshake.bb = 2 : ui32, handshake.name = "trunci25"} : <i64> to <i10>
    %183 = addi %180, %182 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i10>
    %184 = shli %46#6, %83#5 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %185 = trunci %184 {handshake.bb = 2 : ui32, handshake.name = "trunci26"} : <i64> to <i10>
    %186 = shli %46#7, %80#5 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %187 = trunci %186 {handshake.bb = 2 : ui32, handshake.name = "trunci27"} : <i64> to <i10>
    %188 = addi %185, %187 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i10>
    %189 = addi %183, %188 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i10>
    %190 = addi %189, %173 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i10>
    %addressResult_16, %dataResult_17 = load[%190] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load6"} : <i10>, <i32>, <i10>, <i32>
    %191 = subi %dataResult_17, %39#3 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %192 = muli %191, %41#3 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %193 = shrsi %192, %77#2 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %194 = shli %50#4, %89#4 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %195 = trunci %194 {handshake.bb = 2 : ui32, handshake.name = "trunci28"} : <i64> to <i10>
    %196 = shli %50#5, %86#4 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %197 = trunci %196 {handshake.bb = 2 : ui32, handshake.name = "trunci29"} : <i64> to <i10>
    %198 = addi %195, %197 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i10>
    %199 = shli %50#6, %83#4 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %200 = trunci %199 {handshake.bb = 2 : ui32, handshake.name = "trunci30"} : <i64> to <i10>
    %201 = shli %50#7, %80#4 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %202 = trunci %201 {handshake.bb = 2 : ui32, handshake.name = "trunci31"} : <i64> to <i10>
    %203 = addi %200, %202 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i10>
    %204 = addi %198, %203 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i10>
    %205 = addi %204, %174 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_18, %dataResult_19 = store[%205] %193 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store7"} : <i10>, <i32>, <i10>, <i32>
    %206 = shli %54#4, %89#3 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %207 = trunci %206 {handshake.bb = 2 : ui32, handshake.name = "trunci32"} : <i64> to <i10>
    %208 = shli %54#5, %86#3 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %209 = trunci %208 {handshake.bb = 2 : ui32, handshake.name = "trunci33"} : <i64> to <i10>
    %210 = addi %207, %209 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i10>
    %211 = shli %54#6, %83#3 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %212 = trunci %211 {handshake.bb = 2 : ui32, handshake.name = "trunci34"} : <i64> to <i10>
    %213 = shli %54#7, %80#3 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %214 = trunci %213 {handshake.bb = 2 : ui32, handshake.name = "trunci35"} : <i64> to <i10>
    %215 = addi %212, %214 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i10>
    %216 = addi %210, %215 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i10>
    %217 = addi %216, %175 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_20, %dataResult_21 = load[%217] %outputs#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load8"} : <i10>, <i32>, <i10>, <i32>
    %218 = subi %dataResult_21, %39#2 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %219 = muli %218, %41#2 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %220 = shrsi %219, %77#1 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %221 = shli %58#4, %89#2 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %222 = trunci %221 {handshake.bb = 2 : ui32, handshake.name = "trunci36"} : <i64> to <i10>
    %223 = shli %58#5, %86#2 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %224 = trunci %223 {handshake.bb = 2 : ui32, handshake.name = "trunci37"} : <i64> to <i10>
    %225 = addi %222, %224 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i10>
    %226 = shli %58#6, %83#2 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %227 = trunci %226 {handshake.bb = 2 : ui32, handshake.name = "trunci38"} : <i64> to <i10>
    %228 = shli %58#7, %80#2 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %229 = trunci %228 {handshake.bb = 2 : ui32, handshake.name = "trunci39"} : <i64> to <i10>
    %230 = addi %227, %229 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i10>
    %231 = addi %225, %230 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i10>
    %232 = addi %231, %176 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i10>
    %addressResult_22, %dataResult_23 = store[%232] %220 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store9"} : <i10>, <i32>, <i10>, <i32>
    %233 = shli %62#4, %89#1 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %234 = trunci %233 {handshake.bb = 2 : ui32, handshake.name = "trunci40"} : <i64> to <i10>
    %235 = shli %62#5, %86#1 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %236 = trunci %235 {handshake.bb = 2 : ui32, handshake.name = "trunci41"} : <i64> to <i10>
    %237 = addi %234, %236 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i10>
    %238 = shli %62#6, %83#1 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %239 = trunci %238 {handshake.bb = 2 : ui32, handshake.name = "trunci42"} : <i64> to <i10>
    %240 = shli %62#7, %80#1 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %241 = trunci %240 {handshake.bb = 2 : ui32, handshake.name = "trunci43"} : <i64> to <i10>
    %242 = addi %239, %241 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i10>
    %243 = addi %237, %242 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i10>
    %244 = addi %243, %177 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i10>
    %addressResult_24, %dataResult_25 = load[%244] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load10"} : <i10>, <i32>, <i10>, <i32>
    %245 = subi %dataResult_25, %39#1 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %246 = muli %245, %41#1 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %247 = shrsi %246, %77#0 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %248 = shli %66#4, %89#0 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %249 = trunci %248 {handshake.bb = 2 : ui32, handshake.name = "trunci44"} : <i64> to <i10>
    %250 = shli %66#5, %86#0 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %251 = trunci %250 {handshake.bb = 2 : ui32, handshake.name = "trunci45"} : <i64> to <i10>
    %252 = addi %249, %251 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i10>
    %253 = shli %66#6, %83#0 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %254 = trunci %253 {handshake.bb = 2 : ui32, handshake.name = "trunci46"} : <i64> to <i10>
    %255 = shli %66#7, %80#0 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %256 = trunci %255 {handshake.bb = 2 : ui32, handshake.name = "trunci47"} : <i64> to <i10>
    %257 = addi %254, %256 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i10>
    %258 = addi %252, %257 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i10>
    %259 = addi %258, %178 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i10>
    %addressResult_26, %dataResult_27 = store[%259] %247 {handshake.bb = 2 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store11"} : <i10>, <i32>, <i10>, <i32>
    %260 = addi %34, %35 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i6>
    %261:2 = fork [2] %260 {handshake.bb = 2 : ui32, handshake.name = "fork27"} : <i6>
    %262 = trunci %261#0 {handshake.bb = 2 : ui32, handshake.name = "trunci48"} : <i6> to <i5>
    %263 = constant %72 {handshake.bb = 2 : ui32, handshake.name = "constant22", value = 30 : i6} : <>, <i6>
    %264 = cmpi ult, %261#1, %263 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i6>
    %265:11 = fork [11] %264 {handshake.bb = 2 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult, %falseResult = cond_br %265#0, %262 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_28, %falseResult_29 = cond_br %265#1, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %265#2, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %265#3, %42 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %265#10, %44#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_35 {handshake.name = "sink1"} : <i32>
    %trueResult_36, %falseResult_37 = cond_br %265#9, %48#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink2"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %265#8, %52#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink3"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %265#7, %56#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink4"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %265#6, %60#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink5"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %265#5, %64#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink6"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %265#4, %68#3 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %266 = merge %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %267 = merge %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %268 = merge %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %result_48, %index_49 = control_merge [%falseResult_47]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_49 {handshake.name = "sink7"} : <i1>
    %269 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %270 = constant %269 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %271 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %272 = constant %271 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %273 = addi %268, %272 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %274:2 = fork [2] %273 {handshake.bb = 3 : ui32, handshake.name = "fork29"} : <i32>
    %275 = cmpi ne, %274#1, %270 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %276:4 = fork [4] %275 {handshake.bb = 3 : ui32, handshake.name = "fork30"} : <i1>
    %trueResult_50, %falseResult_51 = cond_br %276#3, %274#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_51 {handshake.name = "sink8"} : <i32>
    %trueResult_52, %falseResult_53 = cond_br %276#2, %266 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_53 {handshake.name = "sink9"} : <i32>
    %trueResult_54, %falseResult_55 = cond_br %276#1, %267 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink10"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %276#0, %result_48 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %result_58, %index_59 = control_merge [%falseResult_57]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_59 {handshake.name = "sink11"} : <i1>
    %277:3 = fork [3] %result_58 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

