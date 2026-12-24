module {
  handshake.func @ipow(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["b", "e", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#3, %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"1": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "cond_br2"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    sink %falseResult_1 {handshake.name = "sink1"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_2 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <>
    %9 = mux %22#0 [%trueResult, %trueResult_6] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:3 = fork [3] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %22#1 [%trueResult_0, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i32>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i32>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %17 = trunci %16#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %18 = mux %22#2 [%8, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %19 = buffer %18, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <i32>
    %20 = buffer %19, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %result, %index = control_merge [%trueResult_4, %trueResult_12]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %22:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i1>
    %23 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %25 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %26 = constant %25 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %27 = andi %17, %26 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = false} : <>, <i1>
    %30 = cmpi eq, %27, %29 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %31 = muli %21#1, %12#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %32 = select %30[%21#0, %31] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %33:3 = fork [3] %32 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %34 = muli %12#0, %12#1 {handshake.bb = 1 : ui32, handshake.name = "muli1"} : <i32>
    %35:4 = fork [4] %34 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %36 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %37 = constant %36 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = 1 : i32} : <>, <i32>
    %38 = shrsi %16#1, %37 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %39:4 = fork [4] %38 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i32>
    %40 = trunci %39#0 {handshake.bb = 1 : ui32, handshake.name = "trunci1"} : <i32> to <i1>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i32} : <>, <i32>
    %43 = cmpi sgt, %39#3, %42 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %44:4 = fork [4] %43 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = true} : <>, <i1>
    %47 = andi %40, %46 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %48 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs5_0"} : <>
    %49 = constant %48 {handshake.bb = 1 : ui32, handshake.name = "constant_cs5_0", value = false} : <>, <i1>
    %50 = cmpi eq, %47, %49 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i1>
    %51 = muli %33#2, %35#3 {handshake.bb = 1 : ui32, handshake.name = "muli2"} : <i32>
    %52 = select %50[%33#1, %51] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %53:3 = fork [3] %52 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %54 = muli %35#1, %35#2 {handshake.bb = 1 : ui32, handshake.name = "muli3"} : <i32>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %56 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %57 = constant %56 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = 1 : i32} : <>, <i32>
    %58 = shrsi %39#2, %57 {handshake.bb = 1 : ui32, handshake.name = "shrsi1"} : <i32>
    %59:4 = fork [4] %58 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 1 : ui32, handshake.name = "trunci2"} : <i32> to <i1>
    %61 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %62 = constant %61 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i32} : <>, <i32>
    %63 = cmpi sgt, %59#3, %62 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %64 = select %44#3[%53#2, %33#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %65 = select %44#2[%55#3, %35#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %66 = select %44#1[%59#2, %39#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %67 = andi %44#0, %63 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %68:4 = fork [4] %67 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %69 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs6_0"} : <>
    %70 = constant %69 {handshake.bb = 1 : ui32, handshake.name = "constant_cs6_0", value = true} : <>, <i1>
    %71 = andi %60, %70 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs7_0"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs7_0", value = false} : <>, <i1>
    %74 = cmpi eq, %71, %73 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i1>
    %75 = muli %53#1, %55#2 {handshake.bb = 1 : ui32, handshake.name = "muli4"} : <i32>
    %76 = select %74[%53#0, %75] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %77:3 = fork [3] %76 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i32>
    %78 = muli %55#0, %55#1 {handshake.bb = 1 : ui32, handshake.name = "muli5"} : <i32>
    %79:4 = fork [4] %78 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %80 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %81 = constant %80 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = 1 : i32} : <>, <i32>
    %82 = shrsi %59#1, %81 {handshake.bb = 1 : ui32, handshake.name = "shrsi2"} : <i32>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %84 = trunci %83#0 {handshake.bb = 1 : ui32, handshake.name = "trunci3"} : <i32> to <i1>
    %85 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %86 = constant %85 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i32} : <>, <i32>
    %87 = cmpi sgt, %83#3, %86 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %88 = select %68#3[%77#2, %64] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %89 = select %68#2[%79#3, %65] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %90 = select %68#1[%83#2, %66] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %91 = andi %68#0, %87 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %92:4 = fork [4] %91 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %93 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs8_0"} : <>
    %94 = constant %93 {handshake.bb = 1 : ui32, handshake.name = "constant_cs8_0", value = true} : <>, <i1>
    %95 = andi %84, %94 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs9_0"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs9_0", value = false} : <>, <i1>
    %98 = cmpi eq, %95, %97 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i1>
    %99 = muli %77#1, %79#2 {handshake.bb = 1 : ui32, handshake.name = "muli6"} : <i32>
    %100 = select %98[%77#0, %99] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i32>
    %101:3 = fork [3] %100 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %102 = muli %79#0, %79#1 {handshake.bb = 1 : ui32, handshake.name = "muli7"} : <i32>
    %103:4 = fork [4] %102 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %104 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %105 = constant %104 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = 1 : i32} : <>, <i32>
    %106 = shrsi %83#1, %105 {handshake.bb = 1 : ui32, handshake.name = "shrsi3"} : <i32>
    %107:4 = fork [4] %106 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %108 = trunci %107#0 {handshake.bb = 1 : ui32, handshake.name = "trunci4"} : <i32> to <i1>
    %109 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %110 = constant %109 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i32} : <>, <i32>
    %111 = cmpi sgt, %107#3, %110 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %112 = select %92#3[%101#2, %88] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %113 = select %92#2[%103#3, %89] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %114 = select %92#1[%107#2, %90] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %115 = andi %92#0, %111 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %116:4 = fork [4] %115 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i1>
    %117 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs10_0"} : <>
    %118 = constant %117 {handshake.bb = 1 : ui32, handshake.name = "constant_cs10_0", value = true} : <>, <i1>
    %119 = andi %108, %118 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %120 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs11_0"} : <>
    %121 = constant %120 {handshake.bb = 1 : ui32, handshake.name = "constant_cs11_0", value = false} : <>, <i1>
    %122 = cmpi eq, %119, %121 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i1>
    %123 = muli %101#1, %103#2 {handshake.bb = 1 : ui32, handshake.name = "muli8"} : <i32>
    %124 = select %122[%101#0, %123] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %125:3 = fork [3] %124 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %126 = muli %103#0, %103#1 {handshake.bb = 1 : ui32, handshake.name = "muli9"} : <i32>
    %127:4 = fork [4] %126 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i32>
    %128 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %129 = constant %128 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 1 : i32} : <>, <i32>
    %130 = shrsi %107#1, %129 {handshake.bb = 1 : ui32, handshake.name = "shrsi4"} : <i32>
    %131:4 = fork [4] %130 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %132 = trunci %131#0 {handshake.bb = 1 : ui32, handshake.name = "trunci5"} : <i32> to <i1>
    %133 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %134 = constant %133 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i32} : <>, <i32>
    %135 = cmpi sgt, %131#3, %134 {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %136 = select %116#3[%125#2, %112] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %137 = select %116#2[%127#3, %113] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %138 = select %116#1[%131#2, %114] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %139 = andi %116#0, %135 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %140:4 = fork [4] %139 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i1>
    %141 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs12_0"} : <>
    %142 = constant %141 {handshake.bb = 1 : ui32, handshake.name = "constant_cs12_0", value = true} : <>, <i1>
    %143 = andi %132, %142 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %144 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs13_0"} : <>
    %145 = constant %144 {handshake.bb = 1 : ui32, handshake.name = "constant_cs13_0", value = false} : <>, <i1>
    %146 = cmpi eq, %143, %145 {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i1>
    %147 = muli %125#1, %127#2 {handshake.bb = 1 : ui32, handshake.name = "muli10"} : <i32>
    %148 = select %146[%125#0, %147] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %149:3 = fork [3] %148 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i32>
    %150 = muli %127#0, %127#1 {handshake.bb = 1 : ui32, handshake.name = "muli11"} : <i32>
    %151:4 = fork [4] %150 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 1 : i32} : <>, <i32>
    %154 = shrsi %131#1, %153 {handshake.bb = 1 : ui32, handshake.name = "shrsi5"} : <i32>
    %155:4 = fork [4] %154 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %156 = trunci %155#0 {handshake.bb = 1 : ui32, handshake.name = "trunci6"} : <i32> to <i1>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i32} : <>, <i32>
    %159 = cmpi sgt, %155#3, %158 {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %160 = select %140#3[%149#2, %136] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %161 = select %140#2[%151#3, %137] {handshake.bb = 1 : ui32, handshake.name = "select23"} : <i1>, <i32>
    %162 = select %140#1[%155#2, %138] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %163 = andi %140#0, %159 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %164:4 = fork [4] %163 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %165 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs14_0"} : <>
    %166 = constant %165 {handshake.bb = 1 : ui32, handshake.name = "constant_cs14_0", value = true} : <>, <i1>
    %167 = andi %156, %166 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %168 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs15_0"} : <>
    %169 = constant %168 {handshake.bb = 1 : ui32, handshake.name = "constant_cs15_0", value = false} : <>, <i1>
    %170 = cmpi eq, %167, %169 {handshake.bb = 1 : ui32, handshake.name = "cmpi13"} : <i1>
    %171 = muli %149#1, %151#2 {handshake.bb = 1 : ui32, handshake.name = "muli12"} : <i32>
    %172 = select %170[%149#0, %171] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %173:3 = fork [3] %172 {handshake.bb = 1 : ui32, handshake.name = "fork35"} : <i32>
    %174 = muli %151#0, %151#1 {handshake.bb = 1 : ui32, handshake.name = "muli13"} : <i32>
    %175:4 = fork [4] %174 {handshake.bb = 1 : ui32, handshake.name = "fork36"} : <i32>
    %176 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %177 = constant %176 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 1 : i32} : <>, <i32>
    %178 = shrsi %155#1, %177 {handshake.bb = 1 : ui32, handshake.name = "shrsi6"} : <i32>
    %179:4 = fork [4] %178 {handshake.bb = 1 : ui32, handshake.name = "fork37"} : <i32>
    %180 = trunci %179#0 {handshake.bb = 1 : ui32, handshake.name = "trunci7"} : <i32> to <i1>
    %181 = constant %23 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = true} : <>, <i1>
    %182 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %183 = constant %182 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %184 = cmpi sgt, %179#3, %183 {handshake.bb = 1 : ui32, handshake.name = "cmpi14"} : <i32>
    %185 = select %164#3[%173#2, %160] {handshake.bb = 1 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %186 = select %164#2[%175#3, %161] {handshake.bb = 1 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %187 = select %164#1[%179#2, %162] {handshake.bb = 1 : ui32, handshake.name = "select29"} : <i1>, <i32>
    %188 = andi %164#0, %184 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %189:4 = fork [4] %188 {handshake.bb = 1 : ui32, handshake.name = "fork38"} : <i1>
    %190 = andi %180, %181 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i1>
    %191 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = false} : <>, <i1>
    %192 = cmpi eq, %190, %191 {handshake.bb = 1 : ui32, handshake.name = "cmpi15"} : <i1>
    %193 = muli %173#1, %175#2 {handshake.bb = 1 : ui32, handshake.name = "muli14"} : <i32>
    %194 = select %192[%173#0, %193] {handshake.bb = 1 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %195 = muli %175#0, %175#1 {handshake.bb = 1 : ui32, handshake.name = "muli15"} : <i32>
    %196 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %197 = constant %196 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 1 : i32} : <>, <i32>
    %198 = shrsi %179#1, %197 {handshake.bb = 1 : ui32, handshake.name = "shrsi7"} : <i32>
    %199:2 = fork [2] %198 {handshake.bb = 1 : ui32, handshake.name = "fork39"} : <i32>
    %200 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %201 = constant %200 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %202 = cmpi sgt, %199#1, %201 {handshake.bb = 1 : ui32, handshake.name = "cmpi16"} : <i32>
    %203 = select %189#3[%194, %185] {handshake.bb = 1 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %204 = select %189#2[%195, %186] {handshake.bb = 1 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %205 = select %189#1[%199#0, %187] {handshake.bb = 1 : ui32, handshake.name = "select34"} : <i1>, <i32>
    %206 = andi %189#0, %202 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %207:4 = fork [4] %206 {handshake.bb = 1 : ui32, handshake.name = "fork40"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %207#3, %204 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult_7 {handshake.name = "sink2"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %207#2, %205 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    sink %falseResult_9 {handshake.name = "sink3"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %207#1, %203 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %208 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer6"} : <>
    %209 = buffer %208, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer7"} : <>
    %trueResult_12, %falseResult_13 = cond_br %207#0, %209 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %210 = mux %index_15 [%7, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%falseResult_5, %falseResult_13]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %211 = buffer %result_14, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer10"} : <>
    %212 = buffer %211, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer11"} : <>
    sink %212 {handshake.name = "sink4"} : <>
    %213 = buffer %210, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer8"} : <i32>
    %214 = buffer %213, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer9"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %214, %0#1 : <i32>, <>
  }
}

