module {
  handshake.func @video_filter(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: memref<900xi32>, %arg3: memref<900xi32>, %arg4: memref<900xi32>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, %arg7: !handshake.control<>, %arg8: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["offset", "scale", "pixelR", "pixelG", "pixelB", "pixelR_start", "pixelG_start", "pixelB_start", "start"], resNames = ["pixelR_end", "pixelG_end", "pixelB_end", "end"]} {
    %outputs:2, %memEnd = mem_controller[%arg4 : memref<900xi32>] %arg7 (%26, %addressResult_8, %addressResult_10, %dataResult_11, %addressResult_20, %addressResult_22, %dataResult_23) %result_58 {connectedBlocks = [2 : i32], handshake.name = "mem_controller0"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_0:2, %memEnd_1 = mem_controller[%arg3 : memref<900xi32>] %arg6 (%27, %addressResult_12, %addressResult_14, %dataResult_15, %addressResult_24, %addressResult_26, %dataResult_27) %result_58 {connectedBlocks = [2 : i32], handshake.name = "mem_controller1"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_2:2, %memEnd_3 = mem_controller[%arg2 : memref<900xi32>] %arg5 (%28, %addressResult, %addressResult_6, %dataResult_7, %addressResult_16, %addressResult_18, %dataResult_19) %result_58 {connectedBlocks = [2 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>, !handshake.channel<i32>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %0 = constant %arg8 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %1 = br %0 {handshake.bb = 0 : ui32, handshake.name = "br2"} : <i32>
    %2 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i32>
    %3 = br %arg1 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <i32>
    %4 = br %arg8 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <>
    %5 = mux %index [%1, %trueResult_50] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6 = mux %index [%2, %trueResult_52] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %7 = mux %index [%3, %trueResult_54] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%4, %trueResult_56]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %8 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %9 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i32> to <i64>
    %10 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i32> to <i64>
    %11 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i32> to <i64>
    %12 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i32> to <i64>
    %13 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i32> to <i64>
    %14 = extui %5 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i32> to <i64>
    %15 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %16 = br %6 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %17 = br %7 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %18 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %19 = br %9 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i64>
    %20 = br %10 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i64>
    %21 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <i64>
    %22 = br %12 {handshake.bb = 1 : ui32, handshake.name = "br13"} : <i64>
    %23 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br14"} : <i64>
    %24 = br %14 {handshake.bb = 1 : ui32, handshake.name = "br15"} : <i64>
    %25 = br %result {handshake.bb = 1 : ui32, handshake.name = "br16"} : <>
    %26 = constant %result_4 {handshake.bb = 2 : ui32, handshake.name = "constant1", value = 2 : i32} : <>, <i32>
    %27 = constant %result_4 {handshake.bb = 2 : ui32, handshake.name = "constant2", value = 2 : i32} : <>, <i32>
    %28 = constant %result_4 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = 2 : i32} : <>, <i32>
    %29 = mux %index_5 [%15, %trueResult] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %index_5 [%16, %trueResult_28] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_5 [%17, %trueResult_30] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_5 [%18, %trueResult_32] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_5 [%19, %trueResult_34] {handshake.bb = 2 : ui32, handshake.name = "mux7"} : <i1>, [<i64>, <i64>] to <i64>
    %34 = mux %index_5 [%20, %trueResult_36] {handshake.bb = 2 : ui32, handshake.name = "mux8"} : <i1>, [<i64>, <i64>] to <i64>
    %35 = mux %index_5 [%21, %trueResult_38] {handshake.bb = 2 : ui32, handshake.name = "mux9"} : <i1>, [<i64>, <i64>] to <i64>
    %36 = mux %index_5 [%22, %trueResult_40] {handshake.bb = 2 : ui32, handshake.name = "mux10"} : <i1>, [<i64>, <i64>] to <i64>
    %37 = mux %index_5 [%23, %trueResult_42] {handshake.bb = 2 : ui32, handshake.name = "mux11"} : <i1>, [<i64>, <i64>] to <i64>
    %38 = mux %index_5 [%24, %trueResult_44] {handshake.bb = 2 : ui32, handshake.name = "mux12"} : <i1>, [<i64>, <i64>] to <i64>
    %result_4, %index_5 = control_merge [%25, %trueResult_46]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %39 = source {handshake.bb = 2 : ui32, handshake.name = "source0"} : <>
    %40 = constant %39 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 30 : i32} : <>, <i32>
    %41 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %42 = constant %41 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %43 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %44 = constant %43 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %45 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %46 = constant %45 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %47 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %48 = constant %47 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 4 : i64} : <>, <i64>
    %49 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %50 = constant %49 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = 3 : i64} : <>, <i64>
    %51 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %52 = constant %51 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = 2 : i64} : <>, <i64>
    %53 = source {handshake.bb = 2 : ui32, handshake.name = "source7"} : <>
    %54 = constant %53 {handshake.bb = 2 : ui32, handshake.name = "constant18", value = 1 : i64} : <>, <i64>
    %55 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui6"} : <i32> to <i64>
    %56 = shli %33, %54 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i64>
    %57 = shli %33, %52 {handshake.bb = 2 : ui32, handshake.name = "shli1"} : <i64>
    %58 = addi %56, %57 {handshake.bb = 2 : ui32, handshake.name = "addi15"} : <i64>
    %59 = shli %33, %50 {handshake.bb = 2 : ui32, handshake.name = "shli2"} : <i64>
    %60 = shli %33, %48 {handshake.bb = 2 : ui32, handshake.name = "shli3"} : <i64>
    %61 = addi %59, %60 {handshake.bb = 2 : ui32, handshake.name = "addi16"} : <i64>
    %62 = addi %58, %61 {handshake.bb = 2 : ui32, handshake.name = "addi17"} : <i64>
    %63 = addi %62, %55 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i64>
    %64 = trunci %63 {handshake.bb = 2 : ui32, handshake.name = "index_cast0"} : <i64> to <i32>
    %addressResult, %dataResult = load[%64] %outputs_2#0 {handshake.bb = 2 : ui32, handshake.name = "load0"} : <i32>, <i32>, <i32>, <i32>
    %65 = subi %dataResult, %30 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %66 = muli %65, %31 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %67 = shrsi %66, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi0"} : <i32>
    %68 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui7"} : <i32> to <i64>
    %69 = shli %34, %54 {handshake.bb = 2 : ui32, handshake.name = "shli4"} : <i64>
    %70 = shli %34, %52 {handshake.bb = 2 : ui32, handshake.name = "shli5"} : <i64>
    %71 = addi %69, %70 {handshake.bb = 2 : ui32, handshake.name = "addi18"} : <i64>
    %72 = shli %34, %50 {handshake.bb = 2 : ui32, handshake.name = "shli6"} : <i64>
    %73 = shli %34, %48 {handshake.bb = 2 : ui32, handshake.name = "shli7"} : <i64>
    %74 = addi %72, %73 {handshake.bb = 2 : ui32, handshake.name = "addi19"} : <i64>
    %75 = addi %71, %74 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i64>
    %76 = addi %75, %68 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i64>
    %77 = trunci %76 {handshake.bb = 2 : ui32, handshake.name = "index_cast1"} : <i64> to <i32>
    %addressResult_6, %dataResult_7 = store[%77] %67 {handshake.bb = 2 : ui32, handshake.name = "store1"} : <i32>, <i32>, <i32>, <i32>
    %78 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i32> to <i64>
    %79 = shli %35, %54 {handshake.bb = 2 : ui32, handshake.name = "shli8"} : <i64>
    %80 = shli %35, %52 {handshake.bb = 2 : ui32, handshake.name = "shli9"} : <i64>
    %81 = addi %79, %80 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i64>
    %82 = shli %35, %50 {handshake.bb = 2 : ui32, handshake.name = "shli10"} : <i64>
    %83 = shli %35, %48 {handshake.bb = 2 : ui32, handshake.name = "shli11"} : <i64>
    %84 = addi %82, %83 {handshake.bb = 2 : ui32, handshake.name = "addi22"} : <i64>
    %85 = addi %81, %84 {handshake.bb = 2 : ui32, handshake.name = "addi23"} : <i64>
    %86 = addi %85, %78 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i64>
    %87 = trunci %86 {handshake.bb = 2 : ui32, handshake.name = "index_cast2"} : <i64> to <i32>
    %addressResult_8, %dataResult_9 = load[%87] %outputs#0 {handshake.bb = 2 : ui32, handshake.name = "load2"} : <i32>, <i32>, <i32>, <i32>
    %88 = subi %dataResult_9, %30 {handshake.bb = 2 : ui32, handshake.name = "subi1"} : <i32>
    %89 = muli %88, %31 {handshake.bb = 2 : ui32, handshake.name = "muli4"} : <i32>
    %90 = shrsi %89, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi1"} : <i32>
    %91 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i32> to <i64>
    %92 = shli %36, %54 {handshake.bb = 2 : ui32, handshake.name = "shli12"} : <i64>
    %93 = shli %36, %52 {handshake.bb = 2 : ui32, handshake.name = "shli13"} : <i64>
    %94 = addi %92, %93 {handshake.bb = 2 : ui32, handshake.name = "addi24"} : <i64>
    %95 = shli %36, %50 {handshake.bb = 2 : ui32, handshake.name = "shli14"} : <i64>
    %96 = shli %36, %48 {handshake.bb = 2 : ui32, handshake.name = "shli15"} : <i64>
    %97 = addi %95, %96 {handshake.bb = 2 : ui32, handshake.name = "addi25"} : <i64>
    %98 = addi %94, %97 {handshake.bb = 2 : ui32, handshake.name = "addi26"} : <i64>
    %99 = addi %98, %91 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i64>
    %100 = trunci %99 {handshake.bb = 2 : ui32, handshake.name = "index_cast3"} : <i64> to <i32>
    %addressResult_10, %dataResult_11 = store[%100] %90 {handshake.bb = 2 : ui32, handshake.name = "store3"} : <i32>, <i32>, <i32>, <i32>
    %101 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i32> to <i64>
    %102 = shli %37, %54 {handshake.bb = 2 : ui32, handshake.name = "shli16"} : <i64>
    %103 = shli %37, %52 {handshake.bb = 2 : ui32, handshake.name = "shli17"} : <i64>
    %104 = addi %102, %103 {handshake.bb = 2 : ui32, handshake.name = "addi27"} : <i64>
    %105 = shli %37, %50 {handshake.bb = 2 : ui32, handshake.name = "shli18"} : <i64>
    %106 = shli %37, %48 {handshake.bb = 2 : ui32, handshake.name = "shli19"} : <i64>
    %107 = addi %105, %106 {handshake.bb = 2 : ui32, handshake.name = "addi28"} : <i64>
    %108 = addi %104, %107 {handshake.bb = 2 : ui32, handshake.name = "addi29"} : <i64>
    %109 = addi %108, %101 {handshake.bb = 2 : ui32, handshake.name = "addi4"} : <i64>
    %110 = trunci %109 {handshake.bb = 2 : ui32, handshake.name = "index_cast4"} : <i64> to <i32>
    %addressResult_12, %dataResult_13 = load[%110] %outputs_0#0 {handshake.bb = 2 : ui32, handshake.name = "load4"} : <i32>, <i32>, <i32>, <i32>
    %111 = subi %dataResult_13, %30 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %112 = muli %111, %31 {handshake.bb = 2 : ui32, handshake.name = "muli7"} : <i32>
    %113 = shrsi %112, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi2"} : <i32>
    %114 = extui %29 {handshake.bb = 2 : ui32, handshake.name = "extui11"} : <i32> to <i64>
    %115 = shli %38, %54 {handshake.bb = 2 : ui32, handshake.name = "shli20"} : <i64>
    %116 = shli %38, %52 {handshake.bb = 2 : ui32, handshake.name = "shli21"} : <i64>
    %117 = addi %115, %116 {handshake.bb = 2 : ui32, handshake.name = "addi30"} : <i64>
    %118 = shli %38, %50 {handshake.bb = 2 : ui32, handshake.name = "shli22"} : <i64>
    %119 = shli %38, %48 {handshake.bb = 2 : ui32, handshake.name = "shli23"} : <i64>
    %120 = addi %118, %119 {handshake.bb = 2 : ui32, handshake.name = "addi31"} : <i64>
    %121 = addi %117, %120 {handshake.bb = 2 : ui32, handshake.name = "addi32"} : <i64>
    %122 = addi %121, %114 {handshake.bb = 2 : ui32, handshake.name = "addi5"} : <i64>
    %123 = trunci %122 {handshake.bb = 2 : ui32, handshake.name = "index_cast5"} : <i64> to <i32>
    %addressResult_14, %dataResult_15 = store[%123] %113 {handshake.bb = 2 : ui32, handshake.name = "store5"} : <i32>, <i32>, <i32>, <i32>
    %124 = addi %29, %44 {handshake.bb = 2 : ui32, handshake.name = "addi6"} : <i32>
    %125 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui12"} : <i32> to <i64>
    %126 = shli %33, %54 {handshake.bb = 2 : ui32, handshake.name = "shli24"} : <i64>
    %127 = shli %33, %52 {handshake.bb = 2 : ui32, handshake.name = "shli25"} : <i64>
    %128 = addi %126, %127 {handshake.bb = 2 : ui32, handshake.name = "addi33"} : <i64>
    %129 = shli %33, %50 {handshake.bb = 2 : ui32, handshake.name = "shli26"} : <i64>
    %130 = shli %33, %48 {handshake.bb = 2 : ui32, handshake.name = "shli27"} : <i64>
    %131 = addi %129, %130 {handshake.bb = 2 : ui32, handshake.name = "addi34"} : <i64>
    %132 = addi %128, %131 {handshake.bb = 2 : ui32, handshake.name = "addi35"} : <i64>
    %133 = addi %132, %125 {handshake.bb = 2 : ui32, handshake.name = "addi7"} : <i64>
    %134 = trunci %133 {handshake.bb = 2 : ui32, handshake.name = "index_cast6"} : <i64> to <i32>
    %addressResult_16, %dataResult_17 = load[%134] %outputs_2#1 {handshake.bb = 2 : ui32, handshake.name = "load6"} : <i32>, <i32>, <i32>, <i32>
    %135 = subi %dataResult_17, %30 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %136 = muli %135, %31 {handshake.bb = 2 : ui32, handshake.name = "muli10"} : <i32>
    %137 = shrsi %136, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi3"} : <i32>
    %138 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui13"} : <i32> to <i64>
    %139 = shli %34, %54 {handshake.bb = 2 : ui32, handshake.name = "shli28"} : <i64>
    %140 = shli %34, %52 {handshake.bb = 2 : ui32, handshake.name = "shli29"} : <i64>
    %141 = addi %139, %140 {handshake.bb = 2 : ui32, handshake.name = "addi36"} : <i64>
    %142 = shli %34, %50 {handshake.bb = 2 : ui32, handshake.name = "shli30"} : <i64>
    %143 = shli %34, %48 {handshake.bb = 2 : ui32, handshake.name = "shli31"} : <i64>
    %144 = addi %142, %143 {handshake.bb = 2 : ui32, handshake.name = "addi37"} : <i64>
    %145 = addi %141, %144 {handshake.bb = 2 : ui32, handshake.name = "addi38"} : <i64>
    %146 = addi %145, %138 {handshake.bb = 2 : ui32, handshake.name = "addi8"} : <i64>
    %147 = trunci %146 {handshake.bb = 2 : ui32, handshake.name = "index_cast7"} : <i64> to <i32>
    %addressResult_18, %dataResult_19 = store[%147] %137 {handshake.bb = 2 : ui32, handshake.name = "store7"} : <i32>, <i32>, <i32>, <i32>
    %148 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui14"} : <i32> to <i64>
    %149 = shli %35, %54 {handshake.bb = 2 : ui32, handshake.name = "shli32"} : <i64>
    %150 = shli %35, %52 {handshake.bb = 2 : ui32, handshake.name = "shli33"} : <i64>
    %151 = addi %149, %150 {handshake.bb = 2 : ui32, handshake.name = "addi39"} : <i64>
    %152 = shli %35, %50 {handshake.bb = 2 : ui32, handshake.name = "shli34"} : <i64>
    %153 = shli %35, %48 {handshake.bb = 2 : ui32, handshake.name = "shli35"} : <i64>
    %154 = addi %152, %153 {handshake.bb = 2 : ui32, handshake.name = "addi40"} : <i64>
    %155 = addi %151, %154 {handshake.bb = 2 : ui32, handshake.name = "addi41"} : <i64>
    %156 = addi %155, %148 {handshake.bb = 2 : ui32, handshake.name = "addi9"} : <i64>
    %157 = trunci %156 {handshake.bb = 2 : ui32, handshake.name = "index_cast8"} : <i64> to <i32>
    %addressResult_20, %dataResult_21 = load[%157] %outputs#1 {handshake.bb = 2 : ui32, handshake.name = "load8"} : <i32>, <i32>, <i32>, <i32>
    %158 = subi %dataResult_21, %30 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %159 = muli %158, %31 {handshake.bb = 2 : ui32, handshake.name = "muli13"} : <i32>
    %160 = shrsi %159, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi4"} : <i32>
    %161 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %162 = shli %36, %54 {handshake.bb = 2 : ui32, handshake.name = "shli36"} : <i64>
    %163 = shli %36, %52 {handshake.bb = 2 : ui32, handshake.name = "shli37"} : <i64>
    %164 = addi %162, %163 {handshake.bb = 2 : ui32, handshake.name = "addi42"} : <i64>
    %165 = shli %36, %50 {handshake.bb = 2 : ui32, handshake.name = "shli38"} : <i64>
    %166 = shli %36, %48 {handshake.bb = 2 : ui32, handshake.name = "shli39"} : <i64>
    %167 = addi %165, %166 {handshake.bb = 2 : ui32, handshake.name = "addi43"} : <i64>
    %168 = addi %164, %167 {handshake.bb = 2 : ui32, handshake.name = "addi44"} : <i64>
    %169 = addi %168, %161 {handshake.bb = 2 : ui32, handshake.name = "addi10"} : <i64>
    %170 = trunci %169 {handshake.bb = 2 : ui32, handshake.name = "index_cast9"} : <i64> to <i32>
    %addressResult_22, %dataResult_23 = store[%170] %160 {handshake.bb = 2 : ui32, handshake.name = "store9"} : <i32>, <i32>, <i32>, <i32>
    %171 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui16"} : <i32> to <i64>
    %172 = shli %37, %54 {handshake.bb = 2 : ui32, handshake.name = "shli40"} : <i64>
    %173 = shli %37, %52 {handshake.bb = 2 : ui32, handshake.name = "shli41"} : <i64>
    %174 = addi %172, %173 {handshake.bb = 2 : ui32, handshake.name = "addi45"} : <i64>
    %175 = shli %37, %50 {handshake.bb = 2 : ui32, handshake.name = "shli42"} : <i64>
    %176 = shli %37, %48 {handshake.bb = 2 : ui32, handshake.name = "shli43"} : <i64>
    %177 = addi %175, %176 {handshake.bb = 2 : ui32, handshake.name = "addi46"} : <i64>
    %178 = addi %174, %177 {handshake.bb = 2 : ui32, handshake.name = "addi47"} : <i64>
    %179 = addi %178, %171 {handshake.bb = 2 : ui32, handshake.name = "addi11"} : <i64>
    %180 = trunci %179 {handshake.bb = 2 : ui32, handshake.name = "index_cast10"} : <i64> to <i32>
    %addressResult_24, %dataResult_25 = load[%180] %outputs_0#1 {handshake.bb = 2 : ui32, handshake.name = "load10"} : <i32>, <i32>, <i32>, <i32>
    %181 = subi %dataResult_25, %30 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %182 = muli %181, %31 {handshake.bb = 2 : ui32, handshake.name = "muli16"} : <i32>
    %183 = shrsi %182, %46 {handshake.bb = 2 : ui32, handshake.name = "shrsi5"} : <i32>
    %184 = extui %124 {handshake.bb = 2 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %185 = shli %38, %54 {handshake.bb = 2 : ui32, handshake.name = "shli44"} : <i64>
    %186 = shli %38, %52 {handshake.bb = 2 : ui32, handshake.name = "shli45"} : <i64>
    %187 = addi %185, %186 {handshake.bb = 2 : ui32, handshake.name = "addi48"} : <i64>
    %188 = shli %38, %50 {handshake.bb = 2 : ui32, handshake.name = "shli46"} : <i64>
    %189 = shli %38, %48 {handshake.bb = 2 : ui32, handshake.name = "shli47"} : <i64>
    %190 = addi %188, %189 {handshake.bb = 2 : ui32, handshake.name = "addi49"} : <i64>
    %191 = addi %187, %190 {handshake.bb = 2 : ui32, handshake.name = "addi50"} : <i64>
    %192 = addi %191, %184 {handshake.bb = 2 : ui32, handshake.name = "addi12"} : <i64>
    %193 = trunci %192 {handshake.bb = 2 : ui32, handshake.name = "index_cast11"} : <i64> to <i32>
    %addressResult_26, %dataResult_27 = store[%193] %183 {handshake.bb = 2 : ui32, handshake.name = "store11"} : <i32>, <i32>, <i32>, <i32>
    %194 = addi %29, %42 {handshake.bb = 2 : ui32, handshake.name = "addi13"} : <i32>
    %195 = cmpi ult, %194, %40 {handshake.bb = 2 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %195, %194 {handshake.bb = 2 : ui32, handshake.name = "cond_br2"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %195, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %195, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %195, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %195, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br6"} : <i1>, <i64>
    %trueResult_36, %falseResult_37 = cond_br %195, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    %trueResult_38, %falseResult_39 = cond_br %195, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br8"} : <i1>, <i64>
    %trueResult_40, %falseResult_41 = cond_br %195, %36 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i64>
    %trueResult_42, %falseResult_43 = cond_br %195, %37 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i64>
    %trueResult_44, %falseResult_45 = cond_br %195, %38 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i64>
    %trueResult_46, %falseResult_47 = cond_br %195, %result_4 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %196 = merge %falseResult_29 {handshake.bb = 3 : ui32, handshake.name = "merge0"} : <i32>
    %197 = merge %falseResult_31 {handshake.bb = 3 : ui32, handshake.name = "merge1"} : <i32>
    %198 = merge %falseResult_33 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %result_48, %index_49 = control_merge [%falseResult_47]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %199 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %200 = constant %199 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 30 : i32} : <>, <i32>
    %201 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %202 = constant %201 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 1 : i32} : <>, <i32>
    %203 = addi %198, %202 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %204 = cmpi ne, %203, %200 {handshake.bb = 3 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_50, %falseResult_51 = cond_br %204, %203 {handshake.bb = 3 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %204, %196 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %204, %197 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %204, %result_48 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %result_58, %index_59 = control_merge [%falseResult_57]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %memEnd_3, %memEnd_1, %memEnd, %arg8 : <>, <>, <>, <>
  }
}

