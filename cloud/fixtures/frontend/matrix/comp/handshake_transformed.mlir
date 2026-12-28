module {
  handshake.func @matrix(%arg0: memref<900xi32>, %arg1: memref<900xi32>, %arg2: memref<900xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, %arg6: !handshake.control<>, ...) -> (!handshake.control<>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["inA", "inB", "outC", "inA_start", "inB_start", "outC_start", "start"], resNames = ["inA_end", "inB_end", "outC_end", "end"]} {
    %0:3 = fork [3] %arg6 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %memEnd = mem_controller[%arg2 : memref<900xi32>] %arg5 (%144, %addressResult_29, %dataResult_30) %182#2 {connectedBlocks = [4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i32>, !handshake.channel<i10>, !handshake.channel<i32>) -> ()
    %outputs:2, %memEnd_0 = mem_controller[%arg1 : memref<900xi32>] %arg4 (%addressResult_7, %addressResult_11) %182#1 {connectedBlocks = [3 : i32], handshake.name = "mem_controller4"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %outputs_1:2, %memEnd_2 = mem_controller[%arg0 : memref<900xi32>] %arg3 (%addressResult, %addressResult_9) %182#0 {connectedBlocks = [3 : i32], handshake.name = "mem_controller5"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br3"} : <i1>
    %3 = extui %2 {handshake.bb = 0 : ui32, handshake.name = "extui8"} : <i1> to <i32>
    %4 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br4"} : <>
    %5 = mux %index [%3, %trueResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %6:3 = fork [3] %5 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i32>
    %result, %index = control_merge [%4, %trueResult_45]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %7:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <>
    %8 = constant %7#0 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %9 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i1>
    %10 = extui %9 {handshake.bb = 1 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %11 = br %6#2 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %12 = br %6#0 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %13 = br %6#1 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %14 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %15 = mux %20#2 [%10, %trueResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %16:2 = fork [2] %15 {handshake.bb = 2 : ui32, handshake.name = "fork3"} : <i32>
    %17 = mux %20#3 [%11, %trueResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %20#0 [%12, %trueResult_35] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = mux %20#1 [%13, %trueResult_37] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %result_3, %index_4 = control_merge [%14, %trueResult_39]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %20:4 = fork [4] %index_4 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i1>
    %21:2 = fork [2] %result_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <>
    %22 = constant %21#0 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = false} : <>, <i1>
    %23 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br10"} : <i1>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i1>
    %25 = extui %24#1 {handshake.bb = 2 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %26 = extui %24#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i1> to <i5>
    %27 = br %17 {handshake.bb = 2 : ui32, handshake.name = "br11"} : <i32>
    %28 = br %18 {handshake.bb = 2 : ui32, handshake.name = "br12"} : <i32>
    %29 = br %19 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i32>
    %30 = br %16#1 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %31 = br %16#0 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i32>
    %32 = br %21#1 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <>
    %33 = mux %52#2 [%26, %trueResult] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i5>, <i5>] to <i5>
    %34:4 = fork [4] %33 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i5>
    %35 = extui %34#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i5> to <i10>
    %36 = extui %34#1 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i5> to <i6>
    %37 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 2 : i6} : <>, <i6>
    %38 = extui %34#2 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i5> to <i6>
    %39 = constant %55 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 1 : i6} : <>, <i6>
    %40 = mux %52#4 [%25, %trueResult_13] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %41 = mux %52#5 [%27, %trueResult_15] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %42 = mux %52#0 [%28, %trueResult_17] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %43:2 = fork [2] %42 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i32>
    %44 = extui %43#1 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i32> to <i64>
    %45:8 = fork [8] %44 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %46 = mux %52#1 [%29, %trueResult_19] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %47 = mux %52#6 [%30, %trueResult_21] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %48 = mux %52#3 [%31, %trueResult_23] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %49:3 = fork [3] %48 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i32>
    %50 = trunci %49#0 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i32> to <i10>
    %51 = trunci %49#1 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i10>
    %result_5, %index_6 = control_merge [%32, %trueResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %52:7 = fork [7] %index_6 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i1>
    %53 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %55 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i64} : <>, <i64>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 3 : i64} : <>, <i64>
    %61:4 = fork [4] %60 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 2 : i64} : <>, <i64>
    %64:4 = fork [4] %63 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %65 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %66 = constant %65 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 1 : i64} : <>, <i64>
    %67:4 = fork [4] %66 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %68 = shli %45#0, %67#3 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %70 = shli %45#1, %64#3 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %71 = trunci %70 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %72 = addi %69, %71 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i10>
    %73 = shli %45#2, %61#3 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %74 = trunci %73 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %75 = shli %45#3, %58#3 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %76 = trunci %75 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %77 = addi %74, %76 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i10>
    %78 = addi %72, %77 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i10>
    %79 = addi %78, %35 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %addressResult, %dataResult = load[%79] %outputs_1#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %80 = extui %34#3 {handshake.bb = 3 : ui32, handshake.name = "extui4"} : <i5> to <i64>
    %81:4 = fork [4] %80 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %82 = shli %81#3, %67#2 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %83 = trunci %82 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %84 = shli %81#2, %64#2 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %85 = trunci %84 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %86 = addi %83, %85 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %87 = shli %81#1, %61#2 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci8"} : <i64> to <i10>
    %89 = shli %81#0, %58#2 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %90 = trunci %89 {handshake.bb = 3 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %91 = addi %88, %90 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %92 = addi %86, %91 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %93 = addi %92, %50 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %addressResult_7, %dataResult_8 = load[%93] %outputs#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %94 = muli %dataResult, %dataResult_8 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %95 = addi %40, %94 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %96 = addi %38, %39 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i6>
    %97:2 = fork [2] %96 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i6>
    %98 = extui %97#0 {handshake.bb = 3 : ui32, handshake.name = "extui16"} : <i6> to <i10>
    %99 = shli %45#4, %67#1 {handshake.bb = 3 : ui32, handshake.name = "shli8"} : <i64>
    %100 = trunci %99 {handshake.bb = 3 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %101 = shli %45#5, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli9"} : <i64>
    %102 = trunci %101 {handshake.bb = 3 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %103 = addi %100, %102 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %104 = shli %45#6, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli10"} : <i64>
    %105 = trunci %104 {handshake.bb = 3 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %106 = shli %45#7, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli11"} : <i64>
    %107 = trunci %106 {handshake.bb = 3 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %108 = addi %105, %107 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %109 = addi %103, %108 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %110 = addi %109, %98 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i10>
    %addressResult_9, %dataResult_10 = load[%110] %outputs_1#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %111 = extui %97#1 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i6> to <i64>
    %112:4 = fork [4] %111 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i64>
    %113 = shli %112#3, %67#0 {handshake.bb = 3 : ui32, handshake.name = "shli12"} : <i64>
    %114 = trunci %113 {handshake.bb = 3 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %115 = shli %112#2, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli13"} : <i64>
    %116 = trunci %115 {handshake.bb = 3 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %117 = addi %114, %116 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %118 = shli %112#1, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli14"} : <i64>
    %119 = trunci %118 {handshake.bb = 3 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %120 = shli %112#0, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli15"} : <i64>
    %121 = trunci %120 {handshake.bb = 3 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %122 = addi %119, %121 {handshake.bb = 3 : ui32, handshake.name = "addi21"} : <i10>
    %123 = addi %117, %122 {handshake.bb = 3 : ui32, handshake.name = "addi22"} : <i10>
    %124 = addi %123, %51 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i10>
    %addressResult_11, %dataResult_12 = load[%124] %outputs#1 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load3"} : <i10>, <i32>, <i10>, <i32>
    %125 = muli %dataResult_10, %dataResult_12 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %126 = addi %95, %125 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %127 = addi %36, %37 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i6>
    %128:2 = fork [2] %127 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i6>
    %129 = trunci %128#0 {handshake.bb = 3 : ui32, handshake.name = "trunci18"} : <i6> to <i5>
    %130 = constant %53 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 30 : i6} : <>, <i6>
    %131 = cmpi ult, %128#1, %130 {handshake.bb = 3 : ui32, handshake.name = "cmpi0"} : <i6>
    %132:8 = fork [8] %131 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult, %falseResult = cond_br %132#0, %129 {handshake.bb = 3 : ui32, handshake.name = "cond_br3"} : <i1>, <i5>
    sink %falseResult {handshake.name = "sink0"} : <i5>
    %trueResult_13, %falseResult_14 = cond_br %132#3, %126 {handshake.bb = 3 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    %trueResult_15, %falseResult_16 = cond_br %132#4, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_17, %falseResult_18 = cond_br %132#1, %43#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_19, %falseResult_20 = cond_br %132#2, %46 {handshake.bb = 3 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_21, %falseResult_22 = cond_br %132#5, %47 {handshake.bb = 3 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_23, %falseResult_24 = cond_br %132#7, %49#2 {handshake.bb = 3 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_24 {handshake.name = "sink1"} : <i32>
    %trueResult_25, %falseResult_26 = cond_br %132#6, %result_5 {handshake.bb = 3 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %133 = merge %falseResult_14 {handshake.bb = 4 : ui32, handshake.name = "merge0"} : <i32>
    %134 = merge %falseResult_16 {handshake.bb = 4 : ui32, handshake.name = "merge1"} : <i32>
    %135 = merge %falseResult_18 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %136 = merge %falseResult_20 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %137:2 = fork [2] %136 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %138 = extui %137#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i32> to <i64>
    %139:4 = fork [4] %138 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i64>
    %140 = merge %falseResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge4"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i32>
    %142 = trunci %141#0 {handshake.bb = 4 : ui32, handshake.name = "trunci19"} : <i32> to <i10>
    %result_27, %index_28 = control_merge [%falseResult_26]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_28 {handshake.name = "sink2"} : <i1>
    %143:2 = fork [2] %result_27 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <>
    %144 = constant %143#0 {handshake.bb = 4 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %145 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %146 = constant %145 {handshake.bb = 4 : ui32, handshake.name = "constant18", value = 30 : i32} : <>, <i32>
    %147 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %148 = constant %147 {handshake.bb = 4 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %149 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %150 = constant %149 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = 4 : i64} : <>, <i64>
    %151 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %152 = constant %151 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 3 : i64} : <>, <i64>
    %153 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %154 = constant %153 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i64} : <>, <i64>
    %155 = source {handshake.bb = 4 : ui32, handshake.name = "source12"} : <>
    %156 = constant %155 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 1 : i64} : <>, <i64>
    %157 = shli %139#0, %156 {handshake.bb = 4 : ui32, handshake.name = "shli16"} : <i64>
    %158 = trunci %157 {handshake.bb = 4 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %159 = shli %139#1, %154 {handshake.bb = 4 : ui32, handshake.name = "shli17"} : <i64>
    %160 = trunci %159 {handshake.bb = 4 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %161 = addi %158, %160 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %162 = shli %139#2, %152 {handshake.bb = 4 : ui32, handshake.name = "shli18"} : <i64>
    %163 = trunci %162 {handshake.bb = 4 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %164 = shli %139#3, %150 {handshake.bb = 4 : ui32, handshake.name = "shli19"} : <i64>
    %165 = trunci %164 {handshake.bb = 4 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %167 = addi %161, %166 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %168 = addi %167, %142 {handshake.bb = 4 : ui32, handshake.name = "addi8"} : <i10>
    %addressResult_29, %dataResult_30 = store[%168] %133 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "store4"} : <i10>, <i32>, <i10>, <i32>
    %169 = addi %141#1, %148 {handshake.bb = 4 : ui32, handshake.name = "addi9"} : <i32>
    %170:2 = fork [2] %169 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %171 = cmpi ne, %170#1, %146 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %172:5 = fork [5] %171 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_31, %falseResult_32 = cond_br %172#4, %170#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %falseResult_32 {handshake.name = "sink3"} : <i32>
    %trueResult_33, %falseResult_34 = cond_br %172#3, %134 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_35, %falseResult_36 = cond_br %172#0, %135 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_36 {handshake.name = "sink4"} : <i32>
    %trueResult_37, %falseResult_38 = cond_br %172#1, %137#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_38 {handshake.name = "sink5"} : <i32>
    %trueResult_39, %falseResult_40 = cond_br %172#2, %143#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %173 = merge %falseResult_34 {handshake.bb = 5 : ui32, handshake.name = "merge5"} : <i32>
    %result_41, %index_42 = control_merge [%falseResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_42 {handshake.name = "sink6"} : <i1>
    %174 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %175 = constant %174 {handshake.bb = 5 : ui32, handshake.name = "constant24", value = 30 : i32} : <>, <i32>
    %176 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %177 = constant %176 {handshake.bb = 5 : ui32, handshake.name = "constant25", value = 1 : i32} : <>, <i32>
    %178 = addi %173, %177 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %179:2 = fork [2] %178 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i32>
    %180 = cmpi ne, %179#1, %175 {handshake.bb = 5 : ui32, handshake.name = "cmpi2"} : <i32>
    %181:2 = fork [2] %180 {handshake.bb = 5 : ui32, handshake.name = "fork28"} : <i1>
    %trueResult_43, %falseResult_44 = cond_br %181#1, %179#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %falseResult_44 {handshake.name = "sink7"} : <i32>
    %trueResult_45, %falseResult_46 = cond_br %181#0, %result_41 {handshake.bb = 5 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %result_47, %index_48 = control_merge [%falseResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_48 {handshake.name = "sink8"} : <i1>
    %182:3 = fork [3] %result_47 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <>
    end {handshake.bb = 6 : ui32, handshake.name = "end0"} %memEnd_2, %memEnd_0, %memEnd, %0#1 : <>, <>, <>, <>
  }
}

