module {
  handshake.func @ns_search(%arg0: !handshake.channel<i32>, %arg1: memref<625xi32>, %arg2: memref<625xi32>, %arg3: !handshake.control<>, %arg4: !handshake.control<>, %arg5: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>, !handshake.control<>, !handshake.control<>) attributes {argNames = ["x", "keys", "answer", "keys_start", "answer_start", "start"], resNames = ["out0", "keys_end", "answer_end", "end"]} {
    %0:3 = fork [3] %arg5 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %outputs, %memEnd = mem_controller[%arg2 : memref<625xi32>] %arg4 (%addressResult_36) %300#1 {connectedBlocks = [5 : i32], handshake.name = "mem_controller2"} :    (!handshake.channel<i10>) -> !handshake.channel<i32>
    %outputs_0:2, %memEnd_1 = mem_controller[%arg1 : memref<625xi32>] %arg3 (%addressResult, %addressResult_8) %300#0 {connectedBlocks = [3 : i32, 4 : i32], handshake.name = "mem_controller3"} :    (!handshake.channel<i10>, !handshake.channel<i10>) -> (!handshake.channel<i32>, !handshake.channel<i32>)
    %1 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %2 = br %1 {handshake.bb = 0 : ui32, handshake.name = "br5"} : <i1>
    %3 = extui %2 {handshake.bb = 1 : ui32, handshake.name = "extui8"} : <i1> to <i3>
    %4 = br %arg0 {handshake.bb = 0 : ui32, handshake.name = "br6"} : <i32>
    %5 = br %0#2 {handshake.bb = 0 : ui32, handshake.name = "br7"} : <>
    %6 = mux %9#0 [%3, %trueResult_90] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i3>, <i3>] to <i3>
    %7:2 = fork [2] %6 {handshake.bb = 1 : ui32, handshake.name = "fork1"} : <i3>
    %8 = mux %9#1 [%4, %trueResult_92] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%5, %trueResult_94]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %9:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork2"} : <i1>
    %10:2 = fork [2] %result {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <>
    %11 = constant %10#0 {handshake.bb = 1 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %12 = br %11 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i1>
    %13 = extui %12 {handshake.bb = 2 : ui32, handshake.name = "extui9"} : <i1> to <i3>
    %14 = br %8 {handshake.bb = 1 : ui32, handshake.name = "br9"} : <i32>
    %15 = br %7#1 {handshake.bb = 1 : ui32, handshake.name = "br10"} : <i3>
    %16 = br %7#0 {handshake.bb = 1 : ui32, handshake.name = "br11"} : <i3>
    %17 = br %10#1 {handshake.bb = 1 : ui32, handshake.name = "br12"} : <>
    %18 = mux %23#2 [%13, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i3>, <i3>] to <i3>
    %19:2 = fork [2] %18 {handshake.bb = 2 : ui32, handshake.name = "fork4"} : <i3>
    %20 = mux %23#3 [%14, %trueResult_80] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %21 = mux %23#1 [%15, %trueResult_82] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i3>, <i3>] to <i3>
    %22 = mux %23#0 [%16, %trueResult_84] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i3>, <i3>] to <i3>
    %result_2, %index_3 = control_merge [%17, %trueResult_86]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %23:4 = fork [4] %index_3 {handshake.bb = 2 : ui32, handshake.name = "fork5"} : <i1>
    %24:2 = fork [2] %result_2 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <>
    %25 = constant %24#0 {handshake.bb = 2 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %26 = br %25 {handshake.bb = 2 : ui32, handshake.name = "br13"} : <i1>
    %27 = extui %26 {handshake.bb = 3 : ui32, handshake.name = "extui10"} : <i1> to <i3>
    %28 = br %20 {handshake.bb = 2 : ui32, handshake.name = "br14"} : <i32>
    %29 = br %21 {handshake.bb = 2 : ui32, handshake.name = "br15"} : <i3>
    %30 = br %22 {handshake.bb = 2 : ui32, handshake.name = "br16"} : <i3>
    %31 = br %19#1 {handshake.bb = 2 : ui32, handshake.name = "br17"} : <i3>
    %32 = br %19#0 {handshake.bb = 2 : ui32, handshake.name = "br18"} : <i3>
    %33 = br %24#1 {handshake.bb = 2 : ui32, handshake.name = "br19"} : <>
    %34 = mux %50#4 [%27, %trueResult_62] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i3>, <i3>] to <i3>
    %35:4 = fork [4] %34 {handshake.bb = 3 : ui32, handshake.name = "fork7"} : <i3>
    %36 = extui %35#0 {handshake.bb = 3 : ui32, handshake.name = "extui11"} : <i3> to <i10>
    %37 = mux %50#5 [%28, %trueResult_64] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %38 = mux %50#1 [%29, %trueResult_66] {handshake.bb = 3 : ui32, handshake.name = "mux8"} : <i1>, [<i3>, <i3>] to <i3>
    %39 = mux %50#0 [%30, %trueResult_68] {handshake.bb = 3 : ui32, handshake.name = "mux9"} : <i1>, [<i3>, <i3>] to <i3>
    %40:3 = fork [3] %39 {handshake.bb = 3 : ui32, handshake.name = "fork8"} : <i3>
    %41 = extui %40#0 {handshake.bb = 3 : ui32, handshake.name = "extui12"} : <i3> to <i10>
    %42 = extui %40#2 {handshake.bb = 3 : ui32, handshake.name = "extui13"} : <i3> to <i64>
    %43:5 = fork [5] %42 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i64>
    %44 = mux %50#3 [%31, %trueResult_70] {handshake.bb = 3 : ui32, handshake.name = "mux10"} : <i1>, [<i3>, <i3>] to <i3>
    %45 = mux %50#2 [%32, %trueResult_72] {handshake.bb = 3 : ui32, handshake.name = "mux11"} : <i1>, [<i3>, <i3>] to <i3>
    %46:3 = fork [3] %45 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i3>
    %47 = extui %46#0 {handshake.bb = 3 : ui32, handshake.name = "extui14"} : <i3> to <i10>
    %48 = extui %46#2 {handshake.bb = 3 : ui32, handshake.name = "extui15"} : <i3> to <i64>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <i64>
    %result_4, %index_5 = control_merge [%33, %trueResult_74]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %50:6 = fork [6] %index_5 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i1>
    %51:2 = fork [2] %result_4 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <>
    %52 = source {handshake.bb = 3 : ui32, handshake.name = "source0"} : <>
    %53 = constant %52 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 5 : i64} : <>, <i64>
    %54 = source {handshake.bb = 3 : ui32, handshake.name = "source1"} : <>
    %55 = constant %54 {handshake.bb = 3 : ui32, handshake.name = "constant15", value = 6 : i64} : <>, <i64>
    %56 = source {handshake.bb = 3 : ui32, handshake.name = "source2"} : <>
    %57 = constant %56 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = 4 : i64} : <>, <i64>
    %58:2 = fork [2] %57 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i64>
    %59 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %60 = constant %59 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = 3 : i64} : <>, <i64>
    %61:2 = fork [2] %60 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i64>
    %62 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %63 = constant %62 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = 2 : i64} : <>, <i64>
    %64:2 = fork [2] %63 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i64>
    %65 = extui %35#3 {handshake.bb = 3 : ui32, handshake.name = "extui2"} : <i3> to <i64>
    %66 = shli %43#0, %64#1 {handshake.bb = 3 : ui32, handshake.name = "shli0"} : <i64>
    %67 = trunci %66 {handshake.bb = 3 : ui32, handshake.name = "trunci0"} : <i64> to <i10>
    %68 = shli %43#1, %61#1 {handshake.bb = 3 : ui32, handshake.name = "shli1"} : <i64>
    %69 = trunci %68 {handshake.bb = 3 : ui32, handshake.name = "trunci1"} : <i64> to <i10>
    %70 = addi %67, %69 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i10>
    %71 = addi %41, %70 {handshake.bb = 3 : ui32, handshake.name = "addi14"} : <i10>
    %72 = shli %43#2, %58#1 {handshake.bb = 3 : ui32, handshake.name = "shli2"} : <i64>
    %73 = trunci %72 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i64> to <i10>
    %74 = shli %43#3, %53 {handshake.bb = 3 : ui32, handshake.name = "shli3"} : <i64>
    %75 = trunci %74 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i64> to <i10>
    %76 = shli %43#4, %55 {handshake.bb = 3 : ui32, handshake.name = "shli4"} : <i64>
    %77 = trunci %76 {handshake.bb = 3 : ui32, handshake.name = "trunci4"} : <i64> to <i10>
    %78 = addi %75, %77 {handshake.bb = 3 : ui32, handshake.name = "addi15"} : <i10>
    %79 = addi %73, %78 {handshake.bb = 3 : ui32, handshake.name = "addi16"} : <i10>
    %80 = addi %71, %79 {handshake.bb = 3 : ui32, handshake.name = "addi17"} : <i10>
    %81 = shli %49#0, %61#0 {handshake.bb = 3 : ui32, handshake.name = "shli5"} : <i64>
    %82 = trunci %81 {handshake.bb = 3 : ui32, handshake.name = "trunci5"} : <i64> to <i10>
    %83 = shli %49#1, %58#0 {handshake.bb = 3 : ui32, handshake.name = "shli6"} : <i64>
    %84 = trunci %83 {handshake.bb = 3 : ui32, handshake.name = "trunci6"} : <i64> to <i10>
    %85 = addi %82, %84 {handshake.bb = 3 : ui32, handshake.name = "addi18"} : <i10>
    %86 = addi %47, %85 {handshake.bb = 3 : ui32, handshake.name = "addi19"} : <i10>
    %87 = shli %65, %64#0 {handshake.bb = 3 : ui32, handshake.name = "shli7"} : <i64>
    %88 = trunci %87 {handshake.bb = 3 : ui32, handshake.name = "trunci7"} : <i64> to <i10>
    %89 = addi %36, %88 {handshake.bb = 3 : ui32, handshake.name = "addi20"} : <i10>
    %90 = addi %80, %86 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i10>
    %91 = addi %90, %89 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i10>
    %addressResult, %dataResult = load[%91] %outputs_0#0 {handshake.bb = 3 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load0"} : <i10>, <i32>, <i10>, <i32>
    %92 = constant %51#0 {handshake.bb = 3 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %93 = br %92 {handshake.bb = 3 : ui32, handshake.name = "br20"} : <i1>
    %94 = extui %93 {handshake.bb = 4 : ui32, handshake.name = "extui16"} : <i1> to <i3>
    %95 = br %dataResult {handshake.bb = 3 : ui32, handshake.name = "br21"} : <i32>
    %96 = br %37 {handshake.bb = 3 : ui32, handshake.name = "br22"} : <i32>
    %97 = br %38 {handshake.bb = 3 : ui32, handshake.name = "br23"} : <i3>
    %98 = br %40#1 {handshake.bb = 3 : ui32, handshake.name = "br24"} : <i3>
    %99 = br %44 {handshake.bb = 3 : ui32, handshake.name = "br25"} : <i3>
    %100 = br %46#1 {handshake.bb = 3 : ui32, handshake.name = "br26"} : <i3>
    %101 = br %35#2 {handshake.bb = 3 : ui32, handshake.name = "br27"} : <i3>
    %102 = br %35#1 {handshake.bb = 3 : ui32, handshake.name = "br28"} : <i3>
    %103 = br %51#1 {handshake.bb = 3 : ui32, handshake.name = "br29"} : <>
    %104 = mux %130#6 [%94, %trueResult_40] {handshake.bb = 4 : ui32, handshake.name = "mux12"} : <i1>, [<i3>, <i3>] to <i3>
    %105:3 = fork [3] %104 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i3>
    %106 = extui %105#1 {handshake.bb = 4 : ui32, handshake.name = "extui17"} : <i3> to <i4>
    %107 = extui %105#2 {handshake.bb = 4 : ui32, handshake.name = "extui18"} : <i3> to <i4>
    %108 = constant %132 {handshake.bb = 4 : ui32, handshake.name = "constant5", value = 1 : i4} : <>, <i4>
    %109 = mux %130#7 [%95, %trueResult_42] {handshake.bb = 4 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %110:2 = fork [2] %109 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i32>
    %111 = mux %130#8 [%96, %trueResult_44] {handshake.bb = 4 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %112:2 = fork [2] %111 {handshake.bb = 4 : ui32, handshake.name = "fork19"} : <i32>
    %113 = mux %130#1 [%97, %trueResult_46] {handshake.bb = 4 : ui32, handshake.name = "mux15"} : <i1>, [<i3>, <i3>] to <i3>
    %114 = mux %130#0 [%98, %trueResult_48] {handshake.bb = 4 : ui32, handshake.name = "mux16"} : <i1>, [<i3>, <i3>] to <i3>
    %115:3 = fork [3] %114 {handshake.bb = 4 : ui32, handshake.name = "fork20"} : <i3>
    %116 = extui %115#0 {handshake.bb = 4 : ui32, handshake.name = "extui19"} : <i3> to <i10>
    %117 = extui %115#2 {handshake.bb = 4 : ui32, handshake.name = "extui20"} : <i3> to <i64>
    %118:5 = fork [5] %117 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i64>
    %119 = mux %130#3 [%99, %trueResult_50] {handshake.bb = 4 : ui32, handshake.name = "mux17"} : <i1>, [<i3>, <i3>] to <i3>
    %120 = mux %130#2 [%100, %trueResult_52] {handshake.bb = 4 : ui32, handshake.name = "mux18"} : <i1>, [<i3>, <i3>] to <i3>
    %121:3 = fork [3] %120 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i3>
    %122 = extui %121#0 {handshake.bb = 4 : ui32, handshake.name = "extui21"} : <i3> to <i10>
    %123 = extui %121#2 {handshake.bb = 4 : ui32, handshake.name = "extui22"} : <i3> to <i64>
    %124:2 = fork [2] %123 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i64>
    %125 = mux %130#5 [%101, %trueResult_54] {handshake.bb = 4 : ui32, handshake.name = "mux19"} : <i1>, [<i3>, <i3>] to <i3>
    %126 = mux %130#4 [%102, %trueResult_56] {handshake.bb = 4 : ui32, handshake.name = "mux20"} : <i1>, [<i3>, <i3>] to <i3>
    %127:3 = fork [3] %126 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i3>
    %128 = extui %127#0 {handshake.bb = 4 : ui32, handshake.name = "extui23"} : <i3> to <i10>
    %129 = extui %127#2 {handshake.bb = 4 : ui32, handshake.name = "extui24"} : <i3> to <i64>
    %result_6, %index_7 = control_merge [%103, %trueResult_58]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %130:9 = fork [9] %index_7 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i1>
    %131 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %132 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %133 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %134 = constant %133 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = 5 : i64} : <>, <i64>
    %135 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %136 = constant %135 {handshake.bb = 4 : ui32, handshake.name = "constant22", value = 6 : i64} : <>, <i64>
    %137 = source {handshake.bb = 4 : ui32, handshake.name = "source9"} : <>
    %138 = constant %137 {handshake.bb = 4 : ui32, handshake.name = "constant23", value = 4 : i64} : <>, <i64>
    %139:2 = fork [2] %138 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i64>
    %140 = source {handshake.bb = 4 : ui32, handshake.name = "source10"} : <>
    %141 = constant %140 {handshake.bb = 4 : ui32, handshake.name = "constant24", value = 3 : i64} : <>, <i64>
    %142:2 = fork [2] %141 {handshake.bb = 4 : ui32, handshake.name = "fork27"} : <i64>
    %143 = source {handshake.bb = 4 : ui32, handshake.name = "source11"} : <>
    %144 = constant %143 {handshake.bb = 4 : ui32, handshake.name = "constant25", value = 2 : i64} : <>, <i64>
    %145:2 = fork [2] %144 {handshake.bb = 4 : ui32, handshake.name = "fork28"} : <i64>
    %146 = addi %107, %108 {handshake.bb = 4 : ui32, handshake.name = "addi3"} : <i4>
    %147:3 = fork [3] %146 {handshake.bb = 4 : ui32, handshake.name = "fork29"} : <i4>
    %148 = trunci %147#0 {handshake.bb = 4 : ui32, handshake.name = "trunci8"} : <i4> to <i3>
    %149 = constant %131 {handshake.bb = 4 : ui32, handshake.name = "constant6", value = 5 : i4} : <>, <i4>
    %150 = cmpi ult, %147#2, %149 {handshake.bb = 4 : ui32, handshake.name = "cmpi0"} : <i4>
    %151:2 = fork [2] %150 {handshake.bb = 4 : ui32, handshake.name = "fork30"} : <i1>
    %152 = select %151#0[%147#1, %106] {handshake.bb = 4 : ui32, handshake.name = "select0"} : <i1>, <i4>
    %153 = extui %152 {handshake.bb = 4 : ui32, handshake.name = "extui25"} : <i4> to <i10>
    %154 = shli %118#0, %145#1 {handshake.bb = 4 : ui32, handshake.name = "shli8"} : <i64>
    %155 = trunci %154 {handshake.bb = 4 : ui32, handshake.name = "trunci9"} : <i64> to <i10>
    %156 = shli %118#1, %142#1 {handshake.bb = 4 : ui32, handshake.name = "shli9"} : <i64>
    %157 = trunci %156 {handshake.bb = 4 : ui32, handshake.name = "trunci10"} : <i64> to <i10>
    %158 = addi %155, %157 {handshake.bb = 4 : ui32, handshake.name = "addi21"} : <i10>
    %159 = addi %116, %158 {handshake.bb = 4 : ui32, handshake.name = "addi22"} : <i10>
    %160 = shli %118#2, %139#1 {handshake.bb = 4 : ui32, handshake.name = "shli10"} : <i64>
    %161 = trunci %160 {handshake.bb = 4 : ui32, handshake.name = "trunci11"} : <i64> to <i10>
    %162 = shli %118#3, %134 {handshake.bb = 4 : ui32, handshake.name = "shli11"} : <i64>
    %163 = trunci %162 {handshake.bb = 4 : ui32, handshake.name = "trunci12"} : <i64> to <i10>
    %164 = shli %118#4, %136 {handshake.bb = 4 : ui32, handshake.name = "shli12"} : <i64>
    %165 = trunci %164 {handshake.bb = 4 : ui32, handshake.name = "trunci13"} : <i64> to <i10>
    %166 = addi %163, %165 {handshake.bb = 4 : ui32, handshake.name = "addi23"} : <i10>
    %167 = addi %161, %166 {handshake.bb = 4 : ui32, handshake.name = "addi24"} : <i10>
    %168 = addi %159, %167 {handshake.bb = 4 : ui32, handshake.name = "addi25"} : <i10>
    %169 = shli %124#0, %142#0 {handshake.bb = 4 : ui32, handshake.name = "shli13"} : <i64>
    %170 = trunci %169 {handshake.bb = 4 : ui32, handshake.name = "trunci14"} : <i64> to <i10>
    %171 = shli %124#1, %139#0 {handshake.bb = 4 : ui32, handshake.name = "shli14"} : <i64>
    %172 = trunci %171 {handshake.bb = 4 : ui32, handshake.name = "trunci15"} : <i64> to <i10>
    %173 = addi %170, %172 {handshake.bb = 4 : ui32, handshake.name = "addi26"} : <i10>
    %174 = addi %122, %173 {handshake.bb = 4 : ui32, handshake.name = "addi27"} : <i10>
    %175 = shli %129, %145#0 {handshake.bb = 4 : ui32, handshake.name = "shli15"} : <i64>
    %176 = trunci %175 {handshake.bb = 4 : ui32, handshake.name = "trunci16"} : <i64> to <i10>
    %177 = addi %128, %176 {handshake.bb = 4 : ui32, handshake.name = "addi28"} : <i10>
    %178 = addi %168, %174 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i10>
    %179 = addi %177, %153 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i10>
    %180 = addi %178, %179 {handshake.bb = 4 : ui32, handshake.name = "addi6"} : <i10>
    %addressResult_8, %dataResult_9 = load[%180] %outputs_0#1 {handshake.bb = 4 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load1"} : <i10>, <i32>, <i10>, <i32>
    %181 = cmpi eq, %110#1, %112#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi1"} : <i32>
    %182:13 = fork [13] %181 {handshake.bb = 4 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult, %falseResult = cond_br %182#2, %113 {handshake.bb = 4 : ui32, handshake.name = "cond_br5"} : <i1>, <i3>
    %trueResult_10, %falseResult_11 = cond_br %182#4, %119 {handshake.bb = 4 : ui32, handshake.name = "cond_br6"} : <i1>, <i3>
    %trueResult_12, %falseResult_13 = cond_br %182#6, %125 {handshake.bb = 4 : ui32, handshake.name = "cond_br7"} : <i1>, <i3>
    %trueResult_14, %falseResult_15 = cond_br %182#7, %105#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br8"} : <i1>, <i3>
    sink %falseResult_15 {handshake.name = "sink0"} : <i3>
    %trueResult_16, %falseResult_17 = cond_br %182#12, %110#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %falseResult_17 {handshake.name = "sink1"} : <i32>
    %trueResult_18, %falseResult_19 = cond_br %182#11, %result_6 {handshake.bb = 4 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %182#10, %112#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %182#1, %115#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br12"} : <i1>, <i3>
    sink %trueResult_22 {handshake.name = "sink3"} : <i3>
    %trueResult_24, %falseResult_25 = cond_br %182#3, %121#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br13"} : <i1>, <i3>
    sink %trueResult_24 {handshake.name = "sink4"} : <i3>
    %trueResult_26, %falseResult_27 = cond_br %182#5, %127#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br14"} : <i1>, <i3>
    sink %trueResult_26 {handshake.name = "sink5"} : <i3>
    %trueResult_28, %falseResult_29 = cond_br %182#0, %148 {handshake.bb = 4 : ui32, handshake.name = "cond_br15"} : <i1>, <i3>
    sink %trueResult_28 {handshake.name = "sink6"} : <i3>
    %trueResult_30, %falseResult_31 = cond_br %182#9, %151#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br16"} : <i1>, <i1>
    sink %trueResult_30 {handshake.name = "sink7"} : <i1>
    %trueResult_32, %falseResult_33 = cond_br %182#8, %dataResult_9 {handshake.bb = 4 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink8"} : <i32>
    %183 = merge %trueResult {handshake.bb = 5 : ui32, handshake.name = "merge0"} : <i3>
    %184:2 = fork [2] %183 {handshake.bb = 5 : ui32, handshake.name = "fork32"} : <i3>
    %185 = extui %184#0 {handshake.bb = 5 : ui32, handshake.name = "extui26"} : <i3> to <i10>
    %186 = merge %trueResult_10 {handshake.bb = 5 : ui32, handshake.name = "merge1"} : <i3>
    %187:2 = fork [2] %186 {handshake.bb = 5 : ui32, handshake.name = "fork33"} : <i3>
    %188 = extui %187#0 {handshake.bb = 5 : ui32, handshake.name = "extui27"} : <i3> to <i10>
    %189 = merge %trueResult_12 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i3>
    %190:2 = fork [2] %189 {handshake.bb = 5 : ui32, handshake.name = "fork34"} : <i3>
    %191 = extui %190#0 {handshake.bb = 5 : ui32, handshake.name = "extui28"} : <i3> to <i10>
    %192 = merge %trueResult_14 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i3>
    %193 = extui %192 {handshake.bb = 5 : ui32, handshake.name = "extui29"} : <i3> to <i10>
    %194 = merge %trueResult_16 {handshake.bb = 5 : ui32, handshake.name = "merge4"} : <i32>
    %result_34, %index_35 = control_merge [%trueResult_18]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_35 {handshake.name = "sink9"} : <i1>
    %195 = source {handshake.bb = 5 : ui32, handshake.name = "source12"} : <>
    %196 = constant %195 {handshake.bb = 5 : ui32, handshake.name = "constant26", value = 5 : i64} : <>, <i64>
    %197 = source {handshake.bb = 5 : ui32, handshake.name = "source13"} : <>
    %198 = constant %197 {handshake.bb = 5 : ui32, handshake.name = "constant27", value = 6 : i64} : <>, <i64>
    %199 = source {handshake.bb = 5 : ui32, handshake.name = "source14"} : <>
    %200 = constant %199 {handshake.bb = 5 : ui32, handshake.name = "constant28", value = 4 : i64} : <>, <i64>
    %201:2 = fork [2] %200 {handshake.bb = 5 : ui32, handshake.name = "fork35"} : <i64>
    %202 = source {handshake.bb = 5 : ui32, handshake.name = "source15"} : <>
    %203 = constant %202 {handshake.bb = 5 : ui32, handshake.name = "constant29", value = 3 : i64} : <>, <i64>
    %204:2 = fork [2] %203 {handshake.bb = 5 : ui32, handshake.name = "fork36"} : <i64>
    %205 = source {handshake.bb = 5 : ui32, handshake.name = "source16"} : <>
    %206 = constant %205 {handshake.bb = 5 : ui32, handshake.name = "constant30", value = 2 : i64} : <>, <i64>
    %207:2 = fork [2] %206 {handshake.bb = 5 : ui32, handshake.name = "fork37"} : <i64>
    %208 = extui %184#1 {handshake.bb = 5 : ui32, handshake.name = "extui4"} : <i3> to <i64>
    %209:5 = fork [5] %208 {handshake.bb = 5 : ui32, handshake.name = "fork38"} : <i64>
    %210 = extui %187#1 {handshake.bb = 5 : ui32, handshake.name = "extui5"} : <i3> to <i64>
    %211:2 = fork [2] %210 {handshake.bb = 5 : ui32, handshake.name = "fork39"} : <i64>
    %212 = extui %190#1 {handshake.bb = 5 : ui32, handshake.name = "extui6"} : <i3> to <i64>
    %213 = shli %209#4, %207#1 {handshake.bb = 5 : ui32, handshake.name = "shli16"} : <i64>
    %214 = trunci %213 {handshake.bb = 5 : ui32, handshake.name = "trunci17"} : <i64> to <i10>
    %215 = shli %209#3, %204#1 {handshake.bb = 5 : ui32, handshake.name = "shli17"} : <i64>
    %216 = trunci %215 {handshake.bb = 5 : ui32, handshake.name = "trunci18"} : <i64> to <i10>
    %217 = addi %214, %216 {handshake.bb = 5 : ui32, handshake.name = "addi29"} : <i10>
    %218 = addi %185, %217 {handshake.bb = 5 : ui32, handshake.name = "addi30"} : <i10>
    %219 = shli %209#2, %201#1 {handshake.bb = 5 : ui32, handshake.name = "shli18"} : <i64>
    %220 = trunci %219 {handshake.bb = 5 : ui32, handshake.name = "trunci19"} : <i64> to <i10>
    %221 = shli %209#1, %196 {handshake.bb = 5 : ui32, handshake.name = "shli19"} : <i64>
    %222 = trunci %221 {handshake.bb = 5 : ui32, handshake.name = "trunci20"} : <i64> to <i10>
    %223 = shli %209#0, %198 {handshake.bb = 5 : ui32, handshake.name = "shli20"} : <i64>
    %224 = trunci %223 {handshake.bb = 5 : ui32, handshake.name = "trunci21"} : <i64> to <i10>
    %225 = addi %222, %224 {handshake.bb = 5 : ui32, handshake.name = "addi31"} : <i10>
    %226 = addi %220, %225 {handshake.bb = 5 : ui32, handshake.name = "addi32"} : <i10>
    %227 = addi %218, %226 {handshake.bb = 5 : ui32, handshake.name = "addi33"} : <i10>
    %228 = shli %211#1, %204#0 {handshake.bb = 5 : ui32, handshake.name = "shli21"} : <i64>
    %229 = trunci %228 {handshake.bb = 5 : ui32, handshake.name = "trunci22"} : <i64> to <i10>
    %230 = shli %211#0, %201#0 {handshake.bb = 5 : ui32, handshake.name = "shli22"} : <i64>
    %231 = trunci %230 {handshake.bb = 5 : ui32, handshake.name = "trunci23"} : <i64> to <i10>
    %232 = addi %229, %231 {handshake.bb = 5 : ui32, handshake.name = "addi34"} : <i10>
    %233 = addi %188, %232 {handshake.bb = 5 : ui32, handshake.name = "addi35"} : <i10>
    %234 = shli %212, %207#0 {handshake.bb = 5 : ui32, handshake.name = "shli23"} : <i64>
    %235 = trunci %234 {handshake.bb = 5 : ui32, handshake.name = "trunci24"} : <i64> to <i10>
    %236 = addi %191, %235 {handshake.bb = 5 : ui32, handshake.name = "addi36"} : <i10>
    %237 = addi %227, %233 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i10>
    %238 = addi %236, %193 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i10>
    %239 = addi %237, %238 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i10>
    %addressResult_36, %dataResult_37 = load[%239] %outputs {handshake.bb = 5 : ui32, handshake.mem_interface = #handshake.mem_interface<MC>, handshake.name = "load2"} : <i10>, <i32>, <i10>, <i32>
    %240 = addi %dataResult_37, %194 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %241 = br %240 {handshake.bb = 5 : ui32, handshake.name = "br30"} : <i32>
    %242 = br %result_34 {handshake.bb = 5 : ui32, handshake.name = "br31"} : <>
    %243 = merge %falseResult_21 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %244 = merge %falseResult {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i3>
    %245 = merge %falseResult_23 {handshake.bb = 6 : ui32, handshake.name = "merge7"} : <i3>
    %246 = merge %falseResult_11 {handshake.bb = 6 : ui32, handshake.name = "merge8"} : <i3>
    %247 = merge %falseResult_25 {handshake.bb = 6 : ui32, handshake.name = "merge9"} : <i3>
    %248 = merge %falseResult_13 {handshake.bb = 6 : ui32, handshake.name = "merge10"} : <i3>
    %249 = merge %falseResult_27 {handshake.bb = 6 : ui32, handshake.name = "merge11"} : <i3>
    %250 = merge %falseResult_29 {handshake.bb = 6 : ui32, handshake.name = "merge12"} : <i3>
    %251 = merge %falseResult_31 {handshake.bb = 6 : ui32, handshake.name = "merge13"} : <i1>
    %252:10 = fork [10] %251 {handshake.bb = 6 : ui32, handshake.name = "fork40"} : <i1>
    %253 = merge %falseResult_33 {handshake.bb = 6 : ui32, handshake.name = "merge14"} : <i32>
    %result_38, %index_39 = control_merge [%falseResult_19]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink10"} : <i1>
    %trueResult_40, %falseResult_41 = cond_br %252#0, %250 {handshake.bb = 6 : ui32, handshake.name = "cond_br18"} : <i1>, <i3>
    sink %falseResult_41 {handshake.name = "sink11"} : <i3>
    %trueResult_42, %falseResult_43 = cond_br %252#9, %253 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %252#8, %243 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %252#2, %244 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <i3>
    %trueResult_48, %falseResult_49 = cond_br %252#1, %245 {handshake.bb = 6 : ui32, handshake.name = "cond_br22"} : <i1>, <i3>
    %trueResult_50, %falseResult_51 = cond_br %252#4, %246 {handshake.bb = 6 : ui32, handshake.name = "cond_br23"} : <i1>, <i3>
    %trueResult_52, %falseResult_53 = cond_br %252#3, %247 {handshake.bb = 6 : ui32, handshake.name = "cond_br24"} : <i1>, <i3>
    %trueResult_54, %falseResult_55 = cond_br %252#6, %248 {handshake.bb = 6 : ui32, handshake.name = "cond_br25"} : <i1>, <i3>
    %trueResult_56, %falseResult_57 = cond_br %252#5, %249 {handshake.bb = 6 : ui32, handshake.name = "cond_br26"} : <i1>, <i3>
    sink %falseResult_57 {handshake.name = "sink13"} : <i3>
    %trueResult_58, %falseResult_59 = cond_br %252#7, %result_38 {handshake.bb = 6 : ui32, handshake.name = "cond_br27"} : <i1>, <>
    %254 = merge %falseResult_45 {handshake.bb = 7 : ui32, handshake.name = "merge15"} : <i32>
    %255 = merge %falseResult_47 {handshake.bb = 7 : ui32, handshake.name = "merge16"} : <i3>
    %256 = merge %falseResult_49 {handshake.bb = 7 : ui32, handshake.name = "merge17"} : <i3>
    %257 = merge %falseResult_51 {handshake.bb = 7 : ui32, handshake.name = "merge18"} : <i3>
    %258 = merge %falseResult_53 {handshake.bb = 7 : ui32, handshake.name = "merge19"} : <i3>
    %259 = merge %falseResult_55 {handshake.bb = 7 : ui32, handshake.name = "merge20"} : <i3>
    %260 = extui %259 {handshake.bb = 7 : ui32, handshake.name = "extui30"} : <i3> to <i4>
    %261 = constant %263 {handshake.bb = 7 : ui32, handshake.name = "constant7", value = 1 : i4} : <>, <i4>
    %result_60, %index_61 = control_merge [%falseResult_59]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>] to <>, <i1>
    sink %index_61 {handshake.name = "sink14"} : <i1>
    %262 = source {handshake.bb = 7 : ui32, handshake.name = "source17"} : <>
    %263 = source {handshake.bb = 7 : ui32, handshake.name = "source18"} : <>
    %264 = addi %260, %261 {handshake.bb = 7 : ui32, handshake.name = "addi11"} : <i4>
    %265:2 = fork [2] %264 {handshake.bb = 7 : ui32, handshake.name = "fork41"} : <i4>
    %266 = trunci %265#0 {handshake.bb = 7 : ui32, handshake.name = "trunci25"} : <i4> to <i3>
    %267 = constant %262 {handshake.bb = 7 : ui32, handshake.name = "constant8", value = 5 : i4} : <>, <i4>
    %268 = cmpi ult, %265#1, %267 {handshake.bb = 7 : ui32, handshake.name = "cmpi2"} : <i4>
    %269:7 = fork [7] %268 {handshake.bb = 7 : ui32, handshake.name = "fork42"} : <i1>
    %trueResult_62, %falseResult_63 = cond_br %269#0, %266 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i3>
    sink %falseResult_63 {handshake.name = "sink15"} : <i3>
    %trueResult_64, %falseResult_65 = cond_br %269#5, %254 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_66, %falseResult_67 = cond_br %269#2, %255 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i3>
    %trueResult_68, %falseResult_69 = cond_br %269#1, %256 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <i3>
    %trueResult_70, %falseResult_71 = cond_br %269#4, %257 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i3>
    %trueResult_72, %falseResult_73 = cond_br %269#3, %258 {handshake.bb = 7 : ui32, handshake.name = "cond_br33"} : <i1>, <i3>
    sink %falseResult_73 {handshake.name = "sink16"} : <i3>
    %trueResult_74, %falseResult_75 = cond_br %269#6, %result_60 {handshake.bb = 7 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %270 = merge %falseResult_65 {handshake.bb = 8 : ui32, handshake.name = "merge21"} : <i32>
    %271 = merge %falseResult_67 {handshake.bb = 8 : ui32, handshake.name = "merge22"} : <i3>
    %272 = merge %falseResult_69 {handshake.bb = 8 : ui32, handshake.name = "merge23"} : <i3>
    %273 = merge %falseResult_71 {handshake.bb = 8 : ui32, handshake.name = "merge24"} : <i3>
    %274 = extui %273 {handshake.bb = 8 : ui32, handshake.name = "extui31"} : <i3> to <i4>
    %275 = constant %277 {handshake.bb = 8 : ui32, handshake.name = "constant9", value = 1 : i4} : <>, <i4>
    %result_76, %index_77 = control_merge [%falseResult_75]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    sink %index_77 {handshake.name = "sink17"} : <i1>
    %276 = source {handshake.bb = 8 : ui32, handshake.name = "source19"} : <>
    %277 = source {handshake.bb = 8 : ui32, handshake.name = "source20"} : <>
    %278 = addi %274, %275 {handshake.bb = 8 : ui32, handshake.name = "addi12"} : <i4>
    %279:2 = fork [2] %278 {handshake.bb = 8 : ui32, handshake.name = "fork43"} : <i4>
    %280 = trunci %279#0 {handshake.bb = 8 : ui32, handshake.name = "trunci26"} : <i4> to <i3>
    %281 = constant %276 {handshake.bb = 8 : ui32, handshake.name = "constant10", value = 5 : i4} : <>, <i4>
    %282 = cmpi ult, %279#1, %281 {handshake.bb = 8 : ui32, handshake.name = "cmpi3"} : <i4>
    %283:5 = fork [5] %282 {handshake.bb = 8 : ui32, handshake.name = "fork44"} : <i1>
    %trueResult_78, %falseResult_79 = cond_br %283#0, %280 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <i3>
    sink %falseResult_79 {handshake.name = "sink18"} : <i3>
    %trueResult_80, %falseResult_81 = cond_br %283#3, %270 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %283#2, %271 {handshake.bb = 8 : ui32, handshake.name = "cond_br37"} : <i1>, <i3>
    %trueResult_84, %falseResult_85 = cond_br %283#1, %272 {handshake.bb = 8 : ui32, handshake.name = "cond_br38"} : <i1>, <i3>
    sink %falseResult_85 {handshake.name = "sink19"} : <i3>
    %trueResult_86, %falseResult_87 = cond_br %283#4, %result_76 {handshake.bb = 8 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %284 = merge %falseResult_81 {handshake.bb = 9 : ui32, handshake.name = "merge25"} : <i32>
    %285 = merge %falseResult_83 {handshake.bb = 9 : ui32, handshake.name = "merge26"} : <i3>
    %286 = extui %285 {handshake.bb = 9 : ui32, handshake.name = "extui32"} : <i3> to <i4>
    %287 = constant %290 {handshake.bb = 9 : ui32, handshake.name = "constant38", value = 1 : i4} : <>, <i4>
    %result_88, %index_89 = control_merge [%falseResult_87]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    sink %index_89 {handshake.name = "sink20"} : <i1>
    %288:2 = fork [2] %result_88 {handshake.bb = 9 : ui32, handshake.name = "fork45"} : <>
    %289 = source {handshake.bb = 9 : ui32, handshake.name = "source21"} : <>
    %290 = source {handshake.bb = 9 : ui32, handshake.name = "source22"} : <>
    %291 = addi %286, %287 {handshake.bb = 9 : ui32, handshake.name = "addi13"} : <i4>
    %292:2 = fork [2] %291 {handshake.bb = 9 : ui32, handshake.name = "fork46"} : <i4>
    %293 = trunci %292#0 {handshake.bb = 9 : ui32, handshake.name = "trunci27"} : <i4> to <i3>
    %294 = constant %289 {handshake.bb = 9 : ui32, handshake.name = "constant39", value = 5 : i4} : <>, <i4>
    %295 = cmpi ult, %292#1, %294 {handshake.bb = 9 : ui32, handshake.name = "cmpi4"} : <i4>
    %296:4 = fork [4] %295 {handshake.bb = 9 : ui32, handshake.name = "fork47"} : <i1>
    %trueResult_90, %falseResult_91 = cond_br %296#0, %293 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i3>
    sink %falseResult_91 {handshake.name = "sink21"} : <i3>
    %trueResult_92, %falseResult_93 = cond_br %296#1, %284 {handshake.bb = 9 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    sink %falseResult_93 {handshake.name = "sink22"} : <i32>
    %trueResult_94, %falseResult_95 = cond_br %296#2, %288#1 {handshake.bb = 9 : ui32, handshake.name = "cond_br42"} : <i1>, <>
    %297 = constant %288#0 {handshake.bb = 9 : ui32, handshake.name = "constant40", value = true} : <>, <i1>
    %trueResult_96, %falseResult_97 = cond_br %296#3, %297 {handshake.bb = 9 : ui32, handshake.name = "cond_br43"} : <i1>, <i1>
    sink %trueResult_96 {handshake.name = "sink23"} : <i1>
    %298 = extsi %falseResult_97 {handshake.bb = 9 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %299 = mux %index_99 [%241, %298] {handshake.bb = 10 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %result_98, %index_99 = control_merge [%242, %falseResult_95]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %300:2 = fork [2] %result_98 {handshake.bb = 10 : ui32, handshake.name = "fork48"} : <>
    end {handshake.bb = 10 : ui32, handshake.name = "end0"} %299, %memEnd_1, %memEnd, %0#1 : <i32>, <>, <>, <>
  }
}

