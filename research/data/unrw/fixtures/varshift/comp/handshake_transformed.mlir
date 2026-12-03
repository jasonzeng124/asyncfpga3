module {
  handshake.func @varshift(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = -607000171 : i31} : <>, <i31>
    %trueResult_4, %falseResult_5 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i31>
    sink %trueResult_4 {handshake.name = "sink2"} : <i31>
    %7 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i31> to <i32>
    %8 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %10:3 = fork [3] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %15#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %13:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <>
    %14 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %15:2 = fork [2] %14 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %15#1 {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %17 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %18 = constant %17 {handshake.bb = 1 : ui32, handshake.name = "constant11", value = -1 : i32} : <>, <i32>
    %19 = addi %10#2, %18 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %20 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %21 = cmpi ult, %19, %16 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22:6 = fork [6] %21 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = constant %13#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %22#1, %23 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i1>
    sink %falseResult_7 {handshake.name = "sink4"} : <i1>
    %24 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %26 = constant %13#1 {handshake.bb = 1 : ui32, handshake.name = "constant5", value = -607000171 : i31} : <>, <i31>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %26 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i31>
    sink %falseResult_9 {handshake.name = "sink5"} : <i31>
    %27 = extui %trueResult_8 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i31> to <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#5, %8 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %20 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i1>
    %trueResult_14, %falseResult_15 = cond_br %22#4, %13#2 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <>
    %trueResult_16, %falseResult_17 = cond_br %22#3, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink6"} : <i32>
    %28 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %29 = merge %falseResult_17 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %30 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge4"} : <i1>
    %31:2 = fork [2] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %32 = extui %31#1 {handshake.bb = 2 : ui32, handshake.name = "extui3"} : <i1> to <i32>
    %result_18, %index_19 = control_merge [%falseResult_15]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_19 {handshake.name = "sink7"} : <i1>
    %33:3 = fork [3] %result_18 {handshake.bb = 2 : ui32, handshake.name = "fork9"} : <>
    %34 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %35 = constant %34 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %36:2 = fork [2] %35 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %37 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %38 = constant %37 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %40 = subi %29, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %42 = addi %41#1, %36#1 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %43 = shrui %42, %39#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %44 = shli %43, %39#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %45 = addi %41#0, %36#0 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %46 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %47 = br %46 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %48 = extui %47 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %49 = constant %33#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %50 = br %49 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i31>
    %51 = extui %50 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %52 = br %28 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %53 = br %31#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i1>
    %54 = br %44 {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %55 = br %45 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %56 = br %33#2 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %57 = mux %67#1 [%48, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %58:4 = fork [4] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %67#2 [%51, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %67#3 [%52, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %62:3 = fork [3] %61 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %63 = mux %67#0 [%53, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %64 = mux %67#4 [%54, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %65 = mux %67#5 [%55, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %66:2 = fork [2] %65 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %result_20, %index_21 = control_merge [%56, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %67:6 = fork [6] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %70 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %71 = constant %70 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %74:2 = fork [2] %73 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <>
    %75 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %76 = constant %75 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %77:2 = fork [2] %76 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %78 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %79 = constant %78 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %80 = shrui %60#2, %77#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %82 = trunci %81#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %83 = constant %74#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %84 = andi %82, %83 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %85 = extui %84 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %86 = shli %60#1, %85 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %87 = shrui %62#2, %81#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %88 = xori %86, %87 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %89 = xori %81#1, %72#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %90 = shrsi %60#0, %89 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %91 = xori %88, %90 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %92 = xori %91, %58#3 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %94 = addi %58#2, %79 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %95 = shrui %93#2, %77#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 3 : ui32, handshake.name = "fork23"} : <i32>
    %97 = trunci %96#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %98 = constant %74#1 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = -1 : i3} : <>, <i3>
    %99 = andi %97, %98 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %100 = extui %99 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %101 = shli %93#1, %100 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %102 = shrui %62#1, %96#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %103 = xori %101, %102 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %104 = xori %96#1, %72#0 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %105 = shrsi %93#0, %104 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %106 = xori %103, %105 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %107 = xori %106, %94 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %108 = addi %58#1, %69 {handshake.bb = 3 : ui32, handshake.name = "addi4"} : <i32>
    %109 = cmpi ne, %58#0, %66#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %110:7 = fork [7] %109 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %110#6, %108 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %110#5, %107 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %110#4, %62#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %110#0, %63 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %110#3, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %110#2, %66#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_33 {handshake.name = "sink9"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %110#1, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %111 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %112 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %113 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i1>
    %114 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink10"} : <i1>
    %115 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %116 = constant %115 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %117 = addi %114, %116 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %118 = br %111 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %119:2 = fork [2] %118 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %120 = br %117 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %121 = br %112 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %122 = br %113 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i1>
    %123 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %124 = mux %129#1 [%25#0, %119#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %129#2 [%25#1, %120] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %129#3 [%27, %119#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %129#4 [%trueResult_10, %121] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %129#0 [%trueResult_12, %122] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_38, %index_39 = control_merge [%trueResult_14, %123]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %129:5 = fork [5] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %130 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %131 = constant %130 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %132 = cmpi ne, %128, %131 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %133:5 = fork [5] %132 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %133#0, %127 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %133#1, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %133#2, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %133#3, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %133#4, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink14"} : <i32>
    %134 = merge %trueResult_40 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %135 = merge %trueResult_42 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %136 = merge %trueResult_44 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %137:3 = fork [3] %136 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %result_50, %index_51 = control_merge [%trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink15"} : <i1>
    %138 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %139 = constant %138 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %140 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %141 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %142 = constant %141 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %143 = shrui %137#2, %142 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %144:3 = fork [3] %143 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %145 = trunci %144#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %146 = constant %140 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = -1 : i3} : <>, <i3>
    %147 = andi %145, %146 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i3>
    %148 = extui %147 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %149 = shli %137#1, %148 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %150 = shrui %134, %144#2 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %151 = xori %149, %150 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %152 = xori %144#1, %139 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %153 = shrsi %137#0, %152 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %154 = xori %151, %153 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %155 = xori %154, %135 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %156 = br %155 {handshake.bb = 6 : ui32, handshake.name = "br15"} : <i32>
    %157 = br %result_50 {handshake.bb = 6 : ui32, handshake.name = "br16"} : <>
    %158 = mux %index_53 [%7, %falseResult_49, %156] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_47, %157]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %158, %0#1 : <i32>, <>
  }
}

