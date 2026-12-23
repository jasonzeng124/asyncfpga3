module {
  handshake.func @bit_count(%arg0: !handshake.channel<i64>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["x", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.bufProps = #handshake<bufProps{"0": [0,0], [0,0], 0, 0.000000e+00, 0.000000e+00, 0.000000e+00}>, handshake.name = "fork1"} : <i64>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i64} : <>, <i64>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i64>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %7 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#2, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i64>
    sink %trueResult_2 {handshake.name = "sink0"} : <i64>
    %9 = mux %17#0 [%7, %falseResult_5] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10 = buffer %9, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer0"} : <i32>
    %11 = buffer %10, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer1"} : <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %17#1 [%falseResult_3, %falseResult_9] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i64>, <i64>] to <i64>
    %14 = buffer %13, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer2"} : <i64>
    %15 = buffer %14, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer3"} : <i64>
    %16:2 = fork [2] %15 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i64>
    %result, %index = control_merge [%falseResult_1, %falseResult_7]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %17:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %18 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %19 = constant %18 {handshake.bb = 1 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %20 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %21 = constant %20 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 2 : i32} : <>, <i32>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source6"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant17", value = 3 : i32} : <>, <i32>
    %24 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %25 = constant %24 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 4 : i32} : <>, <i32>
    %26 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %27 = constant %26 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 5 : i32} : <>, <i32>
    %28 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %29 = constant %28 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 6 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 7 : i32} : <>, <i32>
    %32 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %33 = constant %32 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 8 : i32} : <>, <i32>
    %34 = addi %12#7, %19 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_7", value = -1 : i64} : <>, <i64>
    %37 = addi %16#1, %36 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i64>
    %38 = andi %16#0, %37 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i64>
    %39:5 = fork [5] %38 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i64>
    %40 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_8"} : <>
    %41 = constant %40 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_8", value = 0 : i64} : <>, <i64>
    %42 = cmpi eq, %39#4, %41 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i64>
    %43:3 = fork [3] %42 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %44 = addi %12#6, %21 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_6"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_6", value = -1 : i64} : <>, <i64>
    %47 = addi %39#3, %46 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i64>
    %48 = andi %39#2, %47 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i64>
    %49:4 = fork [4] %48 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i64>
    %50 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_7"} : <>
    %51 = constant %50 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_7", value = 0 : i64} : <>, <i64>
    %52 = cmpi eq, %49#3, %51 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i64>
    %53 = select %43#2[%34, %44] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %54 = select %43#1[%39#1, %49#2] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i64>
    %55 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_6"} : <>
    %56 = constant %55 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_6", value = 0 : i64} : <>, <i64>
    %57 = cmpi ne, %39#0, %56 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i64>
    %58 = andi %57, %52 {handshake.bb = 1 : ui32, handshake.name = "andi8"} : <i1>
    %59 = ori %43#0, %58 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %60:4 = fork [4] %59 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i1>
    %61 = addi %12#5, %23 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %62 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_5"} : <>
    %63 = constant %62 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_5", value = -1 : i64} : <>, <i64>
    %64 = addi %49#1, %63 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i64>
    %65 = andi %49#0, %64 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i64>
    %66:4 = fork [4] %65 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i64>
    %67 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_5"} : <>
    %68 = constant %67 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_5", value = 0 : i64} : <>, <i64>
    %69 = cmpi eq, %66#3, %68 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i64>
    %70 = select %60#3[%53, %61] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %71 = select %60#2[%54, %66#2] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i64>
    %72 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %73 = constant %72 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %74 = xori %60#1, %73 {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %75 = andi %74, %69 {handshake.bb = 1 : ui32, handshake.name = "andi9"} : <i1>
    %76 = ori %60#0, %75 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i1>
    %78 = addi %12#4, %25 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %79 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_4"} : <>
    %80 = constant %79 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_4", value = -1 : i64} : <>, <i64>
    %81 = addi %66#1, %80 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i64>
    %82 = andi %66#0, %81 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i64>
    %83:4 = fork [4] %82 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i64>
    %84 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_4"} : <>
    %85 = constant %84 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_4", value = 0 : i64} : <>, <i64>
    %86 = cmpi eq, %83#3, %85 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i64>
    %87 = select %77#3[%70, %78] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %88 = select %77#2[%71, %83#2] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i64>
    %89 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %90 = constant %89 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %91 = xori %77#1, %90 {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %92 = andi %91, %86 {handshake.bb = 1 : ui32, handshake.name = "andi10"} : <i1>
    %93 = ori %77#0, %92 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %94:4 = fork [4] %93 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %95 = addi %12#3, %27 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %96 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %97 = constant %96 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = -1 : i64} : <>, <i64>
    %98 = addi %83#1, %97 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i64>
    %99 = andi %83#0, %98 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i64>
    %100:4 = fork [4] %99 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i64>
    %101 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %102 = constant %101 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 0 : i64} : <>, <i64>
    %103 = cmpi eq, %100#3, %102 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i64>
    %104 = select %94#3[%87, %95] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %105 = select %94#2[%88, %100#2] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i64>
    %106 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %107 = constant %106 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %108 = xori %94#1, %107 {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %109 = andi %108, %103 {handshake.bb = 1 : ui32, handshake.name = "andi11"} : <i1>
    %110 = ori %94#0, %109 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %111:4 = fork [4] %110 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i1>
    %112 = addi %12#2, %29 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %113 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %114 = constant %113 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = -1 : i64} : <>, <i64>
    %115 = addi %100#1, %114 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i64>
    %116 = andi %100#0, %115 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i64>
    %117:4 = fork [4] %116 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i64>
    %118 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %119 = constant %118 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 0 : i64} : <>, <i64>
    %120 = cmpi eq, %117#3, %119 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i64>
    %121 = select %111#3[%104, %112] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %122 = select %111#2[%105, %117#2] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i64>
    %123 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %124 = constant %123 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %125 = xori %111#1, %124 {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %126 = andi %125, %120 {handshake.bb = 1 : ui32, handshake.name = "andi12"} : <i1>
    %127 = ori %111#0, %126 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %128:4 = fork [4] %127 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i1>
    %129 = addi %12#1, %31 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %130 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %131 = constant %130 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = -1 : i64} : <>, <i64>
    %132 = addi %117#1, %131 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i64>
    %133 = andi %117#0, %132 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i64>
    %134:4 = fork [4] %133 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i64>
    %135 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %136 = constant %135 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 0 : i64} : <>, <i64>
    %137 = cmpi eq, %134#3, %136 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i64>
    %138 = select %128#3[%121, %129] {handshake.bb = 1 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %139 = select %128#2[%122, %134#2] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i64>
    %140 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %141 = constant %140 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %142 = xori %128#1, %141 {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %143 = andi %142, %137 {handshake.bb = 1 : ui32, handshake.name = "andi13"} : <i1>
    %144 = ori %128#0, %143 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %145:4 = fork [4] %144 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %146 = addi %12#0, %33 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %147 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %148 = constant %147 {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = -1 : i64} : <>, <i64>
    %149 = addi %134#1, %148 {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i64>
    %150 = andi %134#0, %149 {handshake.bb = 1 : ui32, handshake.name = "andi7"} : <i64>
    %151:2 = fork [2] %150 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i64>
    %152 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %153 = constant %152 {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 0 : i64} : <>, <i64>
    %154 = cmpi eq, %151#1, %153 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i64>
    %155 = select %145#3[%138, %146] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %156 = select %145#2[%139, %151#0] {handshake.bb = 1 : ui32, handshake.name = "select19"} : <i1>, <i64>
    %157 = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %158 = constant %157 {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %159 = xori %145#1, %158 {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %160 = andi %159, %154 {handshake.bb = 1 : ui32, handshake.name = "andi14"} : <i1>
    %161 = ori %145#0, %160 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %162:3 = fork [3] %161 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %162#2, %155 {handshake.bb = 1 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %163 = buffer %result, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 1 : ui32, handshake.name = "buffer4"} : <>
    %164 = buffer %163, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 1 : ui32, handshake.name = "buffer5"} : <>
    %trueResult_6, %falseResult_7 = cond_br %162#1, %164 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %162#0, %156 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i64>
    sink %trueResult_8 {handshake.name = "sink1"} : <i64>
    %165 = mux %index_11 [%8, %trueResult_4] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_10, %index_11 = control_merge [%trueResult_0, %trueResult_6]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %166 = buffer %result_10, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.name = "buffer8"} : <>
    %167 = buffer %166, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.name = "buffer9"} : <>
    sink %167 {handshake.name = "sink2"} : <>
    %168 = buffer %165, bufferType = ONE_SLOT_BREAK_DV, numSlots = 1, dvLatency = 1 {handshake.bb = 2 : ui32, handshake.name = "buffer6"} : <i32>
    %169 = buffer %168, bufferType = ONE_SLOT_BREAK_R, numSlots = 1, dvLatency = 0 {handshake.bb = 2 : ui32, handshake.name = "buffer7"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %169, %0#1 : <i32>, <>
  }
}

