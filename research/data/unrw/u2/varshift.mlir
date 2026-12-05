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
    %36 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = 1 : i32} : <>, <i32>
    %38:2 = fork [2] %37 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %39 = subi %29, %32 {handshake.bb = 2 : ui32, handshake.name = "subi0"} : <i32>
    %40:2 = fork [2] %39 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %41 = addi %40#1, %35 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %42 = shrui %41, %38#1 {handshake.bb = 2 : ui32, handshake.name = "shrui0"} : <i32>
    %43 = shli %42, %38#0 {handshake.bb = 2 : ui32, handshake.name = "shli0"} : <i32>
    %44 = constant %33#0 {handshake.bb = 2 : ui32, handshake.name = "constant6", value = false} : <>, <i1>
    %45 = br %44 {handshake.bb = 2 : ui32, handshake.name = "br3"} : <i1>
    %46 = extui %45 {handshake.bb = 2 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %47 = constant %33#1 {handshake.bb = 2 : ui32, handshake.name = "constant7", value = -607000171 : i31} : <>, <i31>
    %48 = br %47 {handshake.bb = 2 : ui32, handshake.name = "br4"} : <i31>
    %49 = extui %48 {handshake.bb = 2 : ui32, handshake.name = "extui5"} : <i31> to <i32>
    %50 = br %28 {handshake.bb = 2 : ui32, handshake.name = "br5"} : <i32>
    %51 = br %31#0 {handshake.bb = 2 : ui32, handshake.name = "br6"} : <i1>
    %urcmpi20s = source {handshake.bb = 2 : ui32, handshake.name = "sourceurcmpi20"} : <>
    %urcmpi20c = constant %urcmpi20s {handshake.bb = 2 : ui32, handshake.name = "constanturcmpi20", value = -2 : i32} : <>, <i32>
    %urcmpi20d = addi %40#0, %urcmpi20c {handshake.bb = 2 : ui32, handshake.name = "addiurcmpi20"} : <i32>
    %52 = br %urcmpi20d {handshake.bb = 2 : ui32, handshake.name = "br7"} : <i32>
    %53 = br %43 {handshake.bb = 2 : ui32, handshake.name = "br8"} : <i32>
    %54 = br %33#2 {handshake.bb = 2 : ui32, handshake.name = "br9"} : <>
    %55 = mux %65#1 [%46, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %56:3 = fork [3] %55 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %57 = mux %65#2 [%49, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %58:3 = fork [3] %57 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %59 = mux %65#3 [%50, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %60:3 = fork [3] %59 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i32>
    %61 = mux %65#0 [%51, %trueResult_28] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i1>, <i1>] to <i1>
    %62 = mux %65#4 [%52, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %63:2 = fork [2] %62 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %64 = mux %65#5 [%53, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%54, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %65:6 = fork [6] %index_21 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i1>
    %66 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %68 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %69 = constant %68 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 31 : i32} : <>, <i32>
    %70:2 = fork [2] %69 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %71 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %72:2 = fork [2] %71 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <>
    %73 = source {handshake.bb = 3 : ui32, handshake.name = "source8"} : <>
    %74 = constant %73 {handshake.bb = 3 : ui32, handshake.name = "constant20", value = 27 : i32} : <>, <i32>
    %75:2 = fork [2] %74 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %76 = source {handshake.bb = 3 : ui32, handshake.name = "source9"} : <>
    %77 = constant %76 {handshake.bb = 3 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %78 = shrui %58#2, %75#1 {handshake.bb = 3 : ui32, handshake.name = "shrui1"} : <i32>
    %79:3 = fork [3] %78 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i32>
    %80 = trunci %79#0 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i32> to <i3>
    %81 = constant %72#0 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = -1 : i3} : <>, <i3>
    %82 = andi %80, %81 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i3>
    %83 = extui %82 {handshake.bb = 3 : ui32, handshake.name = "extui6"} : <i3> to <i32>
    %84 = shli %58#1, %83 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i32>
    %85 = shrui %60#2, %79#2 {handshake.bb = 3 : ui32, handshake.name = "shrui2"} : <i32>
    %86 = xori %84, %85 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %87 = xori %79#1, %70#1 {handshake.bb = 3 : ui32, handshake.name = "xori1"} : <i32>
    %88 = shrsi %58#0, %87 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %89 = xori %86, %88 {handshake.bb = 3 : ui32, handshake.name = "xori2"} : <i32>
    %90 = xori %89, %56#2 {handshake.bb = 3 : ui32, handshake.name = "xori3"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 3 : ui32, handshake.name = "fork21"} : <i32>
    %92 = addi %56#1, %77 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %93 = shrui %91#2, %75#0 {handshake.bb = 3 : ui32, handshake.name = "shrui3"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 3 : ui32, handshake.name = "fork22"} : <i32>
    %95 = trunci %94#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i3>
    %96 = constant %72#1 {handshake.bb = 3 : ui32, handshake.name = "constant27", value = -1 : i3} : <>, <i3>
    %97 = andi %95, %96 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i3>
    %98 = extui %97 {handshake.bb = 3 : ui32, handshake.name = "extui7"} : <i3> to <i32>
    %99 = shli %91#1, %98 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i32>
    %100 = shrui %60#1, %94#2 {handshake.bb = 3 : ui32, handshake.name = "shrui4"} : <i32>
    %101 = xori %99, %100 {handshake.bb = 3 : ui32, handshake.name = "xori4"} : <i32>
    %102 = xori %94#1, %70#0 {handshake.bb = 3 : ui32, handshake.name = "xori5"} : <i32>
    %103 = shrsi %91#0, %102 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %104 = xori %101, %103 {handshake.bb = 3 : ui32, handshake.name = "xori6"} : <i32>
    %105 = xori %104, %92 {handshake.bb = 3 : ui32, handshake.name = "xori7"} : <i32>
    %urcmpi2f:2 = fork [2] %56#0 {handshake.bb = 3 : ui32, handshake.name = "forkurcmpi2f"} : <i32>
    %106 = addi %urcmpi2f#0, %67 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %108 = cmpi ne, %urcmpi2f#1, %63#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %109:7 = fork [7] %108 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %109#6, %106 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink8"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %109#5, %105 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %109#4, %60#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %109#0, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i1>
    %trueResult_30, %falseResult_31 = cond_br %109#3, %63#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %falseResult_31 {handshake.name = "sink9"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %109#2, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %109#1, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <>
    %110 = merge %falseResult_25 {handshake.bb = 4 : ui32, handshake.name = "merge5"} : <i32>
    %111 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge6"} : <i32>
    %112 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i1>
    %113 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_35]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink10"} : <i1>
    %114 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %115 = constant %114 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 2 : i32} : <>, <i32>
    %116 = addi %113, %115 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %117 = br %110 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %118:2 = fork [2] %117 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %119 = br %116 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %120 = br %111 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %121 = br %112 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i1>
    %122 = br %result_36 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <>
    %123 = mux %128#1 [%25#0, %118#1] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %128#2 [%25#1, %119] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %128#3 [%27, %118#0] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %128#4 [%trueResult_10, %120] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %128#0 [%trueResult_12, %121] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i1>, <i1>] to <i1>
    %result_38, %index_39 = control_merge [%trueResult_14, %122]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %128:5 = fork [5] %index_39 {handshake.bb = 5 : ui32, handshake.name = "fork26"} : <i1>
    %129 = source {handshake.bb = 5 : ui32, handshake.name = "source11"} : <>
    %130 = constant %129 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = false} : <>, <i1>
    %131 = cmpi ne, %127, %130 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i1>
    %132:5 = fork [5] %131 {handshake.bb = 5 : ui32, handshake.name = "fork27"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %132#0, %126 {handshake.bb = 5 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %falseResult_41 {handshake.name = "sink11"} : <i32>
    %trueResult_42, %falseResult_43 = cond_br %132#1, %124 {handshake.bb = 5 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %132#2, %125 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    sink %falseResult_45 {handshake.name = "sink13"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %132#3, %result_38 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %trueResult_48, %falseResult_49 = cond_br %132#4, %123 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_48 {handshake.name = "sink14"} : <i32>
    %133 = merge %trueResult_40 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i32>
    %134 = merge %trueResult_42 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i32>
    %135 = merge %trueResult_44 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i32>
    %136:3 = fork [3] %135 {handshake.bb = 6 : ui32, handshake.name = "fork28"} : <i32>
    %result_50, %index_51 = control_merge [%trueResult_46]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_51 {handshake.name = "sink15"} : <i1>
    %137 = source {handshake.bb = 6 : ui32, handshake.name = "source12"} : <>
    %138 = constant %137 {handshake.bb = 6 : ui32, handshake.name = "constant24", value = 31 : i32} : <>, <i32>
    %139 = source {handshake.bb = 6 : ui32, handshake.name = "source13"} : <>
    %140 = source {handshake.bb = 6 : ui32, handshake.name = "source14"} : <>
    %141 = constant %140 {handshake.bb = 6 : ui32, handshake.name = "constant26", value = 27 : i32} : <>, <i32>
    %142 = shrui %136#2, %141 {handshake.bb = 6 : ui32, handshake.name = "shrui5"} : <i32>
    %143:3 = fork [3] %142 {handshake.bb = 6 : ui32, handshake.name = "fork29"} : <i32>
    %144 = trunci %143#0 {handshake.bb = 6 : ui32, handshake.name = "trunci3"} : <i32> to <i3>
    %145 = constant %139 {handshake.bb = 6 : ui32, handshake.name = "constant29", value = -1 : i3} : <>, <i3>
    %146 = andi %144, %145 {handshake.bb = 6 : ui32, handshake.name = "andi3"} : <i3>
    %147 = extui %146 {handshake.bb = 6 : ui32, handshake.name = "extui8"} : <i3> to <i32>
    %148 = shli %136#1, %147 {handshake.bb = 6 : ui32, handshake.name = "shli3"} : <i32>
    %149 = shrui %133, %143#2 {handshake.bb = 6 : ui32, handshake.name = "shrui6"} : <i32>
    %150 = xori %148, %149 {handshake.bb = 6 : ui32, handshake.name = "xori8"} : <i32>
    %151 = xori %143#1, %138 {handshake.bb = 6 : ui32, handshake.name = "xori9"} : <i32>
    %152 = shrsi %136#0, %151 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %153 = xori %150, %152 {handshake.bb = 6 : ui32, handshake.name = "xori10"} : <i32>
    %154 = xori %153, %134 {handshake.bb = 6 : ui32, handshake.name = "xori11"} : <i32>
    %155 = br %154 {handshake.bb = 6 : ui32, handshake.name = "br15"} : <i32>
    %156 = br %result_50 {handshake.bb = 6 : ui32, handshake.name = "br16"} : <>
    %157 = mux %index_53 [%7, %falseResult_49, %155] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_52, %index_53 = control_merge [%falseResult_3, %falseResult_47, %156]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>, <>] to <>, <i2>
    sink %result_52 {handshake.name = "sink16"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %157, %0#1 : <i32>, <>
  }
}

