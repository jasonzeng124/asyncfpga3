module {
  handshake.func @horner(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi sgt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink2"} : <i1>
    %6 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %8 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %9:3 = fork [3] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = trunci %9#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i3>
    %11 = constant %14#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = -1 : i3} : <>, <i3>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %12:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %13 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %14:2 = fork [2] %13 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %15 = constant %14#1 {handshake.bb = 1 : ui32, handshake.name = "constant12", value = 7 : i32} : <>, <i32>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %17 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = -1 : i32} : <>, <i32>
    %18 = addi %9#2, %17 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %19 = andi %10, %11 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i3>
    %20 = cmpi ult, %18, %15 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %21:5 = fork [5] %20 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %22 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %21#1, %22 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %23 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %24:3 = fork [3] %23 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %21#4, %7 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %21#0, %19 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %21#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %21#2, %9#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink5"} : <i32>
    %25 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %26 = merge %falseResult_15 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %27 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i3>
    %28:2 = fork [2] %27 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i3>
    %29 = extui %28#1 {handshake.bb = 2 : ui32, handshake.name = "extui2"} : <i3> to <i32>
    %result_16, %index_17 = control_merge [%falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_17 {handshake.name = "sink6"} : <i1>
    %30:2 = fork [2] %result_16 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 3 : i32} : <>, <i32>
    %33:2 = fork [2] %32 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -8 : i32} : <>, <i32>
    %36 = subi %26, %29 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %37:2 = fork [2] %36 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %38 = addi %37#1, %35 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %39 = shrui %38, %33#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %40 = shli %39, %33#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %41 = constant %30#0 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %42 = br %41 {handshake.bb = 2 : ui32, handshake.name = "br2"} : <i1>
    %43 = extui %42 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %44:2 = fork [2] %43 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %45 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i32>
    %46 = br %28#0 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i3>
    %47 = br %37#0 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %48 = br %40 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i32>
    %49 = br %30#1 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <>
    %50 = mux %59#1 [%44#0, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %51:9 = fork [9] %50 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %52 = mux %59#2 [%44#1, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %53 = mux %59#3 [%45, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %54:9 = fork [9] %53 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %55 = mux %59#0 [%46, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i3>, <i3>] to <i3>
    %56 = mux %59#4 [%47, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %58 = mux %59#5 [%48, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%49, %trueResult_32]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %59:6 = fork [6] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %60 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %61 = constant %60 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 8 : i32} : <>, <i32>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = 6 : i32} : <>, <i32>
    %64 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %65 = constant %64 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 5 : i32} : <>, <i32>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 4 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant23", value = 1 : i32} : <>, <i32>
    %72 = source {handshake.bb = 3 : ui32, handshake.name = "source10"} : <>
    %73 = constant %72 {handshake.bb = 3 : ui32, handshake.name = "constant24", value = 90 : i32} : <>, <i32>
    %74:8 = fork [8] %73 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source11"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant25", value = 3 : i32} : <>, <i32>
    %77 = source {handshake.bb = 3 : ui32, handshake.name = "source12"} : <>
    %78 = constant %77 {handshake.bb = 3 : ui32, handshake.name = "constant26", value = 7 : i32} : <>, <i32>
    %79 = muli %52, %54#8 {handshake.bb = 3 : ui32, handshake.name = "muli0"} : <i32>
    %80 = xori %51#8, %74#7 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %81 = addi %79, %80 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %82 = addi %51#7, %71 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %83 = muli %81, %54#7 {handshake.bb = 3 : ui32, handshake.name = "muli1"} : <i32>
    %84 = xori %82, %74#6 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %85 = addi %83, %84 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %86 = addi %51#6, %69 {handshake.bb = 3 : ui32, handshake.name = "addi5"} : <i32>
    %87 = muli %85, %54#6 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %88 = xori %86, %74#5 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %89 = addi %87, %88 {handshake.bb = 3 : ui32, handshake.name = "addi6"} : <i32>
    %90 = addi %51#5, %76 {handshake.bb = 3 : ui32, handshake.name = "addi7"} : <i32>
    %91 = muli %89, %54#5 {handshake.bb = 3 : ui32, handshake.name = "muli3"} : <i32>
    %92 = xori %90, %74#4 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %93 = addi %91, %92 {handshake.bb = 3 : ui32, handshake.name = "addi8"} : <i32>
    %94 = addi %51#4, %67 {handshake.bb = 3 : ui32, handshake.name = "addi9"} : <i32>
    %95 = muli %93, %54#4 {handshake.bb = 3 : ui32, handshake.name = "muli4"} : <i32>
    %96 = xori %94, %74#3 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %97 = addi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "addi10"} : <i32>
    %98 = addi %51#3, %65 {handshake.bb = 3 : ui32, handshake.name = "addi11"} : <i32>
    %99 = muli %97, %54#3 {handshake.bb = 3 : ui32, handshake.name = "muli5"} : <i32>
    %100 = xori %98, %74#2 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %101 = addi %99, %100 {handshake.bb = 3 : ui32, handshake.name = "addi12"} : <i32>
    %102 = addi %51#2, %63 {handshake.bb = 3 : ui32, handshake.name = "addi13"} : <i32>
    %103 = muli %101, %54#2 {handshake.bb = 3 : ui32, handshake.name = "muli6"} : <i32>
    %104 = xori %102, %74#1 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %105 = addi %103, %104 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i32>
    %106 = addi %51#1, %78 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i32>
    %107 = muli %105, %54#1 {handshake.bb = 3 : ui32, handshake.name = "muli7"} : <i32>
    %108 = xori %106, %74#0 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %109 = addi %107, %108 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i32>
    %110 = addi %51#0, %61 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i32>
    %111:2 = fork [2] %110 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %112 = cmpi ne, %111#1, %57#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %113:7 = fork [7] %112 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %113#6, %111#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink7"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %113#5, %109 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %113#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %113#0, %55 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i3>
    %trueResult_28, %falseResult_29 = cond_br %113#3, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_29 {handshake.name = "sink8"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %113#2, %58 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %113#1, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %114 = merge %falseResult_23 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %115 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %116 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i3>
    %117 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_34, %index_35 = control_merge [%falseResult_33]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_35 {handshake.name = "sink9"} : <i1>
    %118 = source {handshake.bb = 4 : ui32, handshake.name = "source13"} : <>
    %119 = constant %118 {handshake.bb = 4 : ui32, handshake.name = "constant27", value = 8 : i32} : <>, <i32>
    %120 = addi %117, %119 {handshake.bb = 4 : ui32, handshake.name = "addi18"} : <i32>
    %121 = br %114 {handshake.bb = 4 : ui32, handshake.name = "br8"} : <i32>
    %122:2 = fork [2] %121 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i32>
    %123 = br %120 {handshake.bb = 4 : ui32, handshake.name = "br9"} : <i32>
    %124 = br %115 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %125 = br %116 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i3>
    %126 = br %result_34 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <>
    %127 = mux %133#1 [%24#0, %122#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %133#2 [%24#1, %123] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %129 = mux %133#3 [%24#2, %122#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %130 = mux %133#4 [%trueResult_8, %124] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %131 = mux %133#0 [%trueResult_10, %125] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %132:2 = fork [2] %131 {handshake.bb = 5 : ui32, handshake.name = "fork21"} : <i3>
    %result_36, %index_37 = control_merge [%trueResult_12, %126]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %133:5 = fork [5] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork22"} : <i1>
    %134:3 = fork [3] %result_36 {handshake.bb = 5 : ui32, handshake.name = "fork23"} : <>
    %135 = constant %134#0 {handshake.bb = 5 : ui32, handshake.name = "constant5", value = 0 : i3} : <>, <i3>
    %136 = cmpi ne, %132#1, %135 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i3>
    %137:7 = fork [7] %136 {handshake.bb = 5 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %137#1, %128 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_39 {handshake.name = "sink10"} : <i32>
    %trueResult_40, %falseResult_41 = cond_br %137#2, %129 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %138 = constant %134#1 {handshake.bb = 5 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %trueResult_42, %falseResult_43 = cond_br %137#6, %138 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i1>
    sink %falseResult_43 {handshake.name = "sink12"} : <i1>
    %139 = extui %trueResult_42 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %trueResult_44, %falseResult_45 = cond_br %137#3, %130 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %137#0, %132#0 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    sink %falseResult_47 {handshake.name = "sink14"} : <i3>
    %trueResult_48, %falseResult_49 = cond_br %137#4, %134#2 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_50, %falseResult_51 = cond_br %137#5, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    sink %trueResult_50 {handshake.name = "sink15"} : <i32>
    %140 = mux %149#1 [%trueResult_38, %trueResult_54] {handshake.bb = 6 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %141:2 = fork [2] %140 {handshake.bb = 6 : ui32, handshake.name = "fork25"} : <i32>
    %142 = mux %149#2 [%trueResult_40, %trueResult_56] {handshake.bb = 6 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %143 = mux %149#3 [%139, %trueResult_58] {handshake.bb = 6 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %144 = mux %149#4 [%trueResult_44, %trueResult_60] {handshake.bb = 6 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %145:2 = fork [2] %144 {handshake.bb = 6 : ui32, handshake.name = "fork26"} : <i32>
    %146 = mux %149#0 [%trueResult_46, %trueResult_62] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %147:2 = fork [2] %146 {handshake.bb = 6 : ui32, handshake.name = "fork27"} : <i3>
    %148 = extui %147#1 {handshake.bb = 6 : ui32, handshake.name = "extui5"} : <i3> to <i32>
    %result_52, %index_53 = control_merge [%trueResult_48, %trueResult_64]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %149:5 = fork [5] %index_53 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i1>
    %150 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %151 = constant %150 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = 1 : i32} : <>, <i32>
    %152:2 = fork [2] %151 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %153 = source {handshake.bb = 6 : ui32, handshake.name = "source15"} : <>
    %154 = constant %153 {handshake.bb = 6 : ui32, handshake.name = "constant30", value = 90 : i32} : <>, <i32>
    %155 = muli %142, %145#1 {handshake.bb = 6 : ui32, handshake.name = "muli8"} : <i32>
    %156 = xori %141#1, %154 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %157 = addi %155, %156 {handshake.bb = 6 : ui32, handshake.name = "addi19"} : <i32>
    %158 = addi %141#0, %152#1 {handshake.bb = 6 : ui32, handshake.name = "addi20"} : <i32>
    %159 = addi %143, %152#0 {handshake.bb = 6 : ui32, handshake.name = "addi21"} : <i32>
    %160:2 = fork [2] %159 {handshake.bb = 6 : ui32, handshake.name = "fork30"} : <i32>
    %161 = cmpi ne, %160#1, %148 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %162:6 = fork [6] %161 {handshake.bb = 6 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_54, %falseResult_55 = cond_br %162#5, %158 {handshake.bb = 6 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    sink %falseResult_55 {handshake.name = "sink16"} : <i32>
    %trueResult_56, %falseResult_57 = cond_br %162#4, %157 {handshake.bb = 6 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %162#3, %160#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    sink %falseResult_59 {handshake.name = "sink17"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %162#2, %145#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    sink %falseResult_61 {handshake.name = "sink18"} : <i32>
    %trueResult_62, %falseResult_63 = cond_br %162#0, %147#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    sink %falseResult_63 {handshake.name = "sink19"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %162#1, %result_52 {handshake.bb = 6 : ui32, handshake.name = "cond_br33"} : <i1>, <>
    %163 = mux %index_67 [%6, %falseResult_51, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux16"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_66, %index_67 = control_merge [%falseResult_3, %falseResult_49, %falseResult_65]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_66 {handshake.name = "sink20"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %163, %0#1 : <i32>, <>
  }
}

