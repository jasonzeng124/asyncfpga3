module {
  handshake.func @tfh_cast(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.channel<i32>, %arg3: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "m", "p", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg3 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    sink %arg0 {handshake.name = "sink0"} : <i32>
    %2 = trunci %1#0 {handshake.bb = 0 : ui32, handshake.name = "trunci2"} : <i32> to <i24>
    %3 = constant %4 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = 8 : i24} : <>, <i24>
    %4 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %5 = source {handshake.bb = 0 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = 0 : i8} : <>, <i8>
    %7 = trunci %1#1 {handshake.bb = 0 : ui32, handshake.name = "trunci0"} : <i32> to <i8>
    %8:2 = fork [2] %7 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i8>
    %9 = shrui %2, %3 {handshake.bb = 0 : ui32, handshake.name = "shrui0"} : <i24>
    %10 = trunci %9 {handshake.bb = 0 : ui32, handshake.name = "trunci1"} : <i24> to <i16>
    %11 = cmpi ne, %8#1, %6 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i8>
    %12:5 = fork [5] %11 {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i1>
    %13 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant4", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %12#0, %13 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %14 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui9"} : <i1> to <i32>
    %15 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui10"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %12#4, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %12#3, %10 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i16>
    sink %falseResult_3 {handshake.name = "sink1"} : <i16>
    %trueResult_4, %falseResult_5 = cond_br %12#2, %8#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i8>
    %16 = trunci %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "trunci3"} : <i8> to <i1>
    %17 = extui %16 {handshake.bb = 0 : ui32, handshake.name = "extui11"} : <i1> to <i8>
    %trueResult_6, %falseResult_7 = cond_br %12#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %18 = mux %25#0 [%15, %trueResult_8] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %19:4 = fork [4] %18 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %20 = mux %25#1 [%trueResult_0, %trueResult_10] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %22 = mux %25#2 [%trueResult_2, %trueResult_12] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i16>, <i16>] to <i16>
    %23 = mux %25#3 [%trueResult_4, %trueResult_14] {handshake.bb = 1 : ui32, handshake.name = "mux3"} : <i1>, [<i8>, <i8>] to <i8>
    %24:2 = fork [2] %23 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i8>
    %result, %index = control_merge [%trueResult_6, %trueResult_16]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %25:4 = fork [4] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %29 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %30 = constant %29 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant18", value = 2 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %47 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %48 = constant %47 {handshake.bb = 1 : ui32, handshake.name = "constant20", value = 4 : i32} : <>, <i32>
    %cs3_7s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_7"} : <>
    %cs3_7c = constant %cs3_7s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_7", value = 1 : i8} : <>, <i8>
    %49 = shli %24#1, %cs3_7c {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i8>
    %50 = addi %24#0, %49 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i8>
    %cs3_6s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_6"} : <>
    %cs3_6c = constant %cs3_6s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_6", value = 1 : i8} : <>, <i8>
    %51 = addi %50, %cs3_6c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i8>
    %52:5 = fork [5] %51 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i8>
    %53 = extsi %52#4 {handshake.bb = 1 : ui32, handshake.name = "extsi0"} : <i8> to <i16>
    %54 = addi %22, %53 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i16>
    %55:4 = fork [4] %54 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i16>
    %56 = extsi %55#3 {handshake.bb = 1 : ui32, handshake.name = "extsi1"} : <i16> to <i32>
    %57 = addi %21#1, %56 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %cs2_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_3"} : <>
    %cs2_3c = constant %cs2_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_3", value = 5 : i32} : <>, <i32>
    %58 = cmpi sgt, %21#0, %cs2_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %59 = extui %58 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %60 = addi %57, %59 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %cs1_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_3"} : <>
    %cs1_3c = constant %cs1_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_3", value = 15 : i16} : <>, <i16>
    %61 = shrui %55#2, %cs1_3c {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i16>
    %62 = extui %61 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i16> to <i32>
    %63 = subi %60, %62 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %64:3 = fork [3] %63 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %65 = addi %19#3, %30 {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %66:2 = fork [2] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i32>
    %cs4_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_3"} : <>
    %cs4_3c = constant %cs4_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_3", value = 0 : i8} : <>, <i8>
    %67 = cmpi ne, %52#3, %cs4_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i8>
    %cs0_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = 40 : i32} : <>, <i32>
    %68 = cmpi ult, %66#1, %cs0_3c {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %69 = andi %67, %68 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %70:5 = fork [5] %69 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i1>
    %cs3_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_5"} : <>
    %cs3_5c = constant %cs3_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_5", value = 1 : i8} : <>, <i8>
    %71 = shli %52#2, %cs3_5c {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i8>
    %72 = addi %52#1, %71 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i8>
    %cs3_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_4"} : <>
    %cs3_4c = constant %cs3_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_4", value = 1 : i8} : <>, <i8>
    %73 = addi %72, %cs3_4c {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i8>
    %74:5 = fork [5] %73 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i8>
    %75 = extsi %74#4 {handshake.bb = 1 : ui32, handshake.name = "extsi2"} : <i8> to <i16>
    %76 = addi %55#1, %75 {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i16>
    %77:4 = fork [4] %76 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i16>
    %78 = extsi %77#3 {handshake.bb = 1 : ui32, handshake.name = "extsi3"} : <i16> to <i32>
    %79 = addi %64#2, %78 {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %cs2_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_2"} : <>
    %cs2_2c = constant %cs2_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_2", value = 5 : i32} : <>, <i32>
    %80 = cmpi sgt, %64#1, %cs2_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %81 = extui %80 {handshake.bb = 1 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %82 = addi %79, %81 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %cs1_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_2"} : <>
    %cs1_2c = constant %cs1_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_2", value = 15 : i16} : <>, <i16>
    %83 = shrui %77#2, %cs1_2c {handshake.bb = 1 : ui32, handshake.name = "shrui2"} : <i16>
    %84 = extui %83 {handshake.bb = 1 : ui32, handshake.name = "extui3"} : <i16> to <i32>
    %85 = subi %82, %84 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %86:3 = fork [3] %85 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %87 = addi %19#2, %44 {handshake.bb = 1 : ui32, handshake.name = "addi19"} : <i32>
    %88:2 = fork [2] %87 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %cs4_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_2"} : <>
    %cs4_2c = constant %cs4_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_2", value = 0 : i8} : <>, <i8>
    %89 = cmpi ne, %74#3, %cs4_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i8>
    %cs0_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = 40 : i32} : <>, <i32>
    %90 = cmpi ult, %88#1, %cs0_2c {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %91 = andi %89, %90 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %92 = select %70#4[%74#2, %52#0] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i8>
    %93 = select %70#3[%77#1, %55#0] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i16>
    %94 = select %70#2[%86#2, %64#0] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %95 = select %70#1[%88#0, %66#0] {handshake.bb = 1 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %96 = andi %70#0, %91 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %97:5 = fork [5] %96 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %cs3_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_3"} : <>
    %cs3_3c = constant %cs3_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_3", value = 1 : i8} : <>, <i8>
    %98 = shli %74#1, %cs3_3c {handshake.bb = 1 : ui32, handshake.name = "shli2"} : <i8>
    %99 = addi %74#0, %98 {handshake.bb = 1 : ui32, handshake.name = "addi22"} : <i8>
    %cs3_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_2"} : <>
    %cs3_2c = constant %cs3_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_2", value = 1 : i8} : <>, <i8>
    %100 = addi %99, %cs3_2c {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i8>
    %101:5 = fork [5] %100 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i8>
    %102 = extsi %101#4 {handshake.bb = 1 : ui32, handshake.name = "extsi4"} : <i8> to <i16>
    %103 = addi %77#0, %102 {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i16>
    %104:4 = fork [4] %103 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i16>
    %105 = extsi %104#3 {handshake.bb = 1 : ui32, handshake.name = "extsi5"} : <i16> to <i32>
    %106 = addi %86#1, %105 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 5 : i32} : <>, <i32>
    %107 = cmpi sgt, %86#0, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %108 = extui %107 {handshake.bb = 1 : ui32, handshake.name = "extui4"} : <i1> to <i32>
    %109 = addi %106, %108 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 15 : i16} : <>, <i16>
    %110 = shrui %104#2, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "shrui3"} : <i16>
    %111 = extui %110 {handshake.bb = 1 : ui32, handshake.name = "extui5"} : <i16> to <i32>
    %112 = subi %109, %111 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %113:3 = fork [3] %112 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i32>
    %114 = addi %19#1, %46 {handshake.bb = 1 : ui32, handshake.name = "addi23"} : <i32>
    %115:2 = fork [2] %114 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %cs4_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %cs4_1c = constant %cs4_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 0 : i8} : <>, <i8>
    %116 = cmpi ne, %101#3, %cs4_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i8>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = 40 : i32} : <>, <i32>
    %117 = cmpi ult, %115#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %118 = andi %116, %117 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %119 = select %97#4[%101#2, %92] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i8>
    %120 = select %97#3[%104#1, %93] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i16>
    %121 = select %97#2[%113#2, %94] {handshake.bb = 1 : ui32, handshake.name = "select7"} : <i1>, <i32>
    %122 = select %97#1[%115#0, %95] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %123 = andi %97#0, %118 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %124:5 = fork [5] %123 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i1>
    %cs3_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 1 : i8} : <>, <i8>
    %125 = shli %101#1, %cs3_1c {handshake.bb = 1 : ui32, handshake.name = "shli3"} : <i8>
    %126 = addi %101#0, %125 {handshake.bb = 1 : ui32, handshake.name = "addi24"} : <i8>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 1 : i8} : <>, <i8>
    %127 = addi %126, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i8>
    %128:3 = fork [3] %127 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i8>
    %129 = extsi %128#2 {handshake.bb = 1 : ui32, handshake.name = "extsi6"} : <i8> to <i16>
    %130 = addi %104#0, %129 {handshake.bb = 1 : ui32, handshake.name = "addi16"} : <i16>
    %131:3 = fork [3] %130 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i16>
    %132 = extsi %131#2 {handshake.bb = 1 : ui32, handshake.name = "extsi7"} : <i16> to <i32>
    %133 = addi %113#1, %132 {handshake.bb = 1 : ui32, handshake.name = "addi17"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 5 : i32} : <>, <i32>
    %134 = cmpi sgt, %113#0, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi10"} : <i32>
    %135 = extui %134 {handshake.bb = 1 : ui32, handshake.name = "extui6"} : <i1> to <i32>
    %136 = addi %133, %135 {handshake.bb = 1 : ui32, handshake.name = "addi18"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 15 : i16} : <>, <i16>
    %137 = shrui %131#1, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "shrui4"} : <i16>
    %138 = extui %137 {handshake.bb = 1 : ui32, handshake.name = "extui7"} : <i16> to <i32>
    %139 = subi %136, %138 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %140 = addi %19#0, %48 {handshake.bb = 1 : ui32, handshake.name = "addi25"} : <i32>
    %141:2 = fork [2] %140 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 0 : i8} : <>, <i8>
    %142 = cmpi ne, %128#1, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi11"} : <i8>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = 40 : i32} : <>, <i32>
    %143 = cmpi ult, %141#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi12"} : <i32>
    %144 = andi %142, %143 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %145 = select %124#4[%128#0, %119] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i8>
    %146 = select %124#3[%131#0, %120] {handshake.bb = 1 : ui32, handshake.name = "select11"} : <i1>, <i16>
    %147 = select %124#2[%139, %121] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %148 = select %124#1[%141#0, %122] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %149 = andi %124#0, %144 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %150:5 = fork [5] %149 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %trueResult_8, %falseResult_9 = cond_br %150#4, %148 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %150#3, %147 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %150#2, %146 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i16>
    sink %falseResult_13 {handshake.name = "sink2"} : <i16>
    %trueResult_14, %falseResult_15 = cond_br %150#1, %145 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i8>
    %trueResult_16, %falseResult_17 = cond_br %150#0, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %151 = mux %154#0 [%17, %falseResult_15] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i8>, <i8>] to <i8>
    %152 = mux %154#1 [%falseResult_1, %falseResult_11] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %153 = mux %154#2 [%14, %falseResult_9] {handshake.bb = 2 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %result_18, %index_19 = control_merge [%falseResult_7, %falseResult_17]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %154:3 = fork [3] %index_19 {handshake.bb = 2 : ui32, handshake.name = "fork32"} : <i1>
    sink %result_18 {handshake.name = "sink3"} : <>
    %155 = extui %151 {handshake.bb = 2 : ui32, handshake.name = "extui8"} : <i8> to <i32>
    %156 = addi %152, %155 {handshake.bb = 2 : ui32, handshake.name = "addi20"} : <i32>
    %157 = addi %156, %153 {handshake.bb = 2 : ui32, handshake.name = "addi21"} : <i32>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %157, %0#1 : <i32>, <>
  }
}

