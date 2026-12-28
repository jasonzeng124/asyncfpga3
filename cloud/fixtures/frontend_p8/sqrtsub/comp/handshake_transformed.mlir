module {
  handshake.func @sqrtsub(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:5 = fork [5] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#4 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:4 = fork [4] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %5 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult, %falseResult = cond_br %4#0, %5 {handshake.bb = 0 : ui32, handshake.name = "cond_br2"} : <i1>, <i1>
    %6 = extui %falseResult {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %7 = extui %trueResult {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#3, %0#3 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink0"} : <i32>
    %8 = constant %0#1 {handshake.bb = 0 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %trueResult_4, %falseResult_5 = cond_br %4#1, %8 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i1>
    sink %trueResult_4 {handshake.name = "sink1"} : <i1>
    %9 = extui %falseResult_5 {handshake.bb = 0 : ui32, handshake.name = "extui2"} : <i1> to <i32>
    %10 = mux %15#0 [%falseResult_3, %falseResult_11] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %11 = mux %15#1 [%6, %falseResult_7] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %12:8 = fork [8] %11 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %13 = mux %15#2 [%9, %falseResult_13] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %14:9 = fork [9] %13 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_9]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %15:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %22 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %23 = constant %22 {handshake.bb = 1 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %30 = source {handshake.bb = 1 : ui32, handshake.name = "source5"} : <>
    %31 = constant %30 {handshake.bb = 1 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %35 = source {handshake.bb = 1 : ui32, handshake.name = "source7"} : <>
    %36 = constant %35 {handshake.bb = 1 : ui32, handshake.name = "constant21", value = 10 : i32} : <>, <i32>
    %37 = source {handshake.bb = 1 : ui32, handshake.name = "source8"} : <>
    %38 = constant %37 {handshake.bb = 1 : ui32, handshake.name = "constant22", value = 5 : i32} : <>, <i32>
    %39 = source {handshake.bb = 1 : ui32, handshake.name = "source9"} : <>
    %40 = constant %39 {handshake.bb = 1 : ui32, handshake.name = "constant23", value = 12 : i32} : <>, <i32>
    %41 = source {handshake.bb = 1 : ui32, handshake.name = "source10"} : <>
    %42 = constant %41 {handshake.bb = 1 : ui32, handshake.name = "constant24", value = 14 : i32} : <>, <i32>
    %43 = source {handshake.bb = 1 : ui32, handshake.name = "source11"} : <>
    %44 = constant %43 {handshake.bb = 1 : ui32, handshake.name = "constant25", value = 7 : i32} : <>, <i32>
    %45 = source {handshake.bb = 1 : ui32, handshake.name = "source12"} : <>
    %46 = constant %45 {handshake.bb = 1 : ui32, handshake.name = "constant26", value = 16 : i32} : <>, <i32>
    %47 = subi %10, %14#8 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %48:4 = fork [4] %47 {handshake.bb = 1 : ui32, handshake.name = "fork11"} : <i32>
    %cs1_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_1", value = 2 : i32} : <>, <i32>
    %49 = addi %14#7, %cs1_1c {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %50:4 = fork [4] %49 {handshake.bb = 1 : ui32, handshake.name = "fork12"} : <i32>
    %51 = addi %12#7, %23 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %52 = cmpi slt, %48#3, %50#3 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %53:4 = fork [4] %52 {handshake.bb = 1 : ui32, handshake.name = "fork13"} : <i1>
    %54 = subi %48#2, %50#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %55:3 = fork [3] %54 {handshake.bb = 1 : ui32, handshake.name = "fork14"} : <i32>
    %cs2_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_1", value = 4 : i32} : <>, <i32>
    %56 = addi %14#6, %cs2_1c {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %57:3 = fork [3] %56 {handshake.bb = 1 : ui32, handshake.name = "fork15"} : <i32>
    %cs1_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs1_0", value = 2 : i32} : <>, <i32>
    %58 = addi %12#6, %cs1_0c {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %59 = cmpi slt, %55#2, %57#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %60 = select %53#3[%48#1, %55#1] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %61 = select %53#2[%50#1, %57#1] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %62 = select %53#1[%51, %58] {handshake.bb = 1 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %63 = cmpi sge, %48#0, %50#0 {handshake.bb = 1 : ui32, handshake.name = "cmpi9"} : <i32>
    %64 = andi %63, %59 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %65 = ori %53#0, %64 {handshake.bb = 1 : ui32, handshake.name = "ori0"} : <i1>
    %66:5 = fork [5] %65 {handshake.bb = 1 : ui32, handshake.name = "fork16"} : <i1>
    %67 = subi %55#0, %57#0 {handshake.bb = 1 : ui32, handshake.name = "subi2"} : <i32>
    %68:3 = fork [3] %67 {handshake.bb = 1 : ui32, handshake.name = "fork17"} : <i32>
    %cs3_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_1"} : <>
    %cs3_1c = constant %cs3_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_1", value = 6 : i32} : <>, <i32>
    %69 = addi %14#5, %cs3_1c {handshake.bb = 1 : ui32, handshake.name = "addi4"} : <i32>
    %70:3 = fork [3] %69 {handshake.bb = 1 : ui32, handshake.name = "fork18"} : <i32>
    %71 = addi %12#5, %31 {handshake.bb = 1 : ui32, handshake.name = "addi5"} : <i32>
    %72 = cmpi slt, %68#2, %70#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %73 = select %66#4[%60, %68#1] {handshake.bb = 1 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %74 = select %66#3[%61, %70#1] {handshake.bb = 1 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %75 = select %66#2[%62, %71] {handshake.bb = 1 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %cs0_5s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_5"} : <>
    %cs0_5c = constant %cs0_5s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_5", value = true} : <>, <i1>
    %76 = xori %66#1, %cs0_5c {handshake.bb = 1 : ui32, handshake.name = "xori0"} : <i1>
    %77 = andi %76, %72 {handshake.bb = 1 : ui32, handshake.name = "andi1"} : <i1>
    %78 = ori %66#0, %77 {handshake.bb = 1 : ui32, handshake.name = "ori1"} : <i1>
    %79:5 = fork [5] %78 {handshake.bb = 1 : ui32, handshake.name = "fork19"} : <i1>
    %80 = subi %68#0, %70#0 {handshake.bb = 1 : ui32, handshake.name = "subi3"} : <i32>
    %81:3 = fork [3] %80 {handshake.bb = 1 : ui32, handshake.name = "fork20"} : <i32>
    %cs4_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_1"} : <>
    %cs4_1c = constant %cs4_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_1", value = 8 : i32} : <>, <i32>
    %82 = addi %14#4, %cs4_1c {handshake.bb = 1 : ui32, handshake.name = "addi6"} : <i32>
    %83:3 = fork [3] %82 {handshake.bb = 1 : ui32, handshake.name = "fork21"} : <i32>
    %cs2_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs2_0", value = 4 : i32} : <>, <i32>
    %84 = addi %12#4, %cs2_0c {handshake.bb = 1 : ui32, handshake.name = "addi7"} : <i32>
    %85 = cmpi slt, %81#2, %83#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi4"} : <i32>
    %86 = select %79#4[%73, %81#1] {handshake.bb = 1 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %87 = select %79#3[%74, %83#1] {handshake.bb = 1 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %88 = select %79#2[%75, %84] {handshake.bb = 1 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %cs0_4s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_4"} : <>
    %cs0_4c = constant %cs0_4s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_4", value = true} : <>, <i1>
    %89 = xori %79#1, %cs0_4c {handshake.bb = 1 : ui32, handshake.name = "xori1"} : <i1>
    %90 = andi %89, %85 {handshake.bb = 1 : ui32, handshake.name = "andi2"} : <i1>
    %91 = ori %79#0, %90 {handshake.bb = 1 : ui32, handshake.name = "ori2"} : <i1>
    %92:5 = fork [5] %91 {handshake.bb = 1 : ui32, handshake.name = "fork22"} : <i1>
    %93 = subi %81#0, %83#0 {handshake.bb = 1 : ui32, handshake.name = "subi4"} : <i32>
    %94:3 = fork [3] %93 {handshake.bb = 1 : ui32, handshake.name = "fork23"} : <i32>
    %95 = addi %14#3, %36 {handshake.bb = 1 : ui32, handshake.name = "addi8"} : <i32>
    %96:3 = fork [3] %95 {handshake.bb = 1 : ui32, handshake.name = "fork24"} : <i32>
    %97 = addi %12#3, %38 {handshake.bb = 1 : ui32, handshake.name = "addi9"} : <i32>
    %98 = cmpi slt, %94#2, %96#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi5"} : <i32>
    %99 = select %92#4[%86, %94#1] {handshake.bb = 1 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %100 = select %92#3[%87, %96#1] {handshake.bb = 1 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %101 = select %92#2[%88, %97] {handshake.bb = 1 : ui32, handshake.name = "select14"} : <i1>, <i32>
    %cs0_3s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_3"} : <>
    %cs0_3c = constant %cs0_3s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_3", value = true} : <>, <i1>
    %102 = xori %92#1, %cs0_3c {handshake.bb = 1 : ui32, handshake.name = "xori2"} : <i1>
    %103 = andi %102, %98 {handshake.bb = 1 : ui32, handshake.name = "andi3"} : <i1>
    %104 = ori %92#0, %103 {handshake.bb = 1 : ui32, handshake.name = "ori3"} : <i1>
    %105:5 = fork [5] %104 {handshake.bb = 1 : ui32, handshake.name = "fork25"} : <i1>
    %106 = subi %94#0, %96#0 {handshake.bb = 1 : ui32, handshake.name = "subi5"} : <i32>
    %107:3 = fork [3] %106 {handshake.bb = 1 : ui32, handshake.name = "fork26"} : <i32>
    %108 = addi %14#2, %40 {handshake.bb = 1 : ui32, handshake.name = "addi10"} : <i32>
    %109:3 = fork [3] %108 {handshake.bb = 1 : ui32, handshake.name = "fork27"} : <i32>
    %cs3_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs3_0"} : <>
    %cs3_0c = constant %cs3_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs3_0", value = 6 : i32} : <>, <i32>
    %110 = addi %12#2, %cs3_0c {handshake.bb = 1 : ui32, handshake.name = "addi11"} : <i32>
    %111 = cmpi slt, %107#2, %109#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi6"} : <i32>
    %112 = select %105#4[%99, %107#1] {handshake.bb = 1 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %113 = select %105#3[%100, %109#1] {handshake.bb = 1 : ui32, handshake.name = "select17"} : <i1>, <i32>
    %114 = select %105#2[%101, %110] {handshake.bb = 1 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %cs0_2s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_2"} : <>
    %cs0_2c = constant %cs0_2s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_2", value = true} : <>, <i1>
    %115 = xori %105#1, %cs0_2c {handshake.bb = 1 : ui32, handshake.name = "xori3"} : <i1>
    %116 = andi %115, %111 {handshake.bb = 1 : ui32, handshake.name = "andi4"} : <i1>
    %117 = ori %105#0, %116 {handshake.bb = 1 : ui32, handshake.name = "ori4"} : <i1>
    %118:5 = fork [5] %117 {handshake.bb = 1 : ui32, handshake.name = "fork28"} : <i1>
    %119 = subi %107#0, %109#0 {handshake.bb = 1 : ui32, handshake.name = "subi6"} : <i32>
    %120:3 = fork [3] %119 {handshake.bb = 1 : ui32, handshake.name = "fork29"} : <i32>
    %121 = addi %14#1, %42 {handshake.bb = 1 : ui32, handshake.name = "addi12"} : <i32>
    %122:3 = fork [3] %121 {handshake.bb = 1 : ui32, handshake.name = "fork30"} : <i32>
    %123 = addi %12#1, %44 {handshake.bb = 1 : ui32, handshake.name = "addi13"} : <i32>
    %124 = cmpi slt, %120#2, %122#2 {handshake.bb = 1 : ui32, handshake.name = "cmpi7"} : <i32>
    %125 = select %118#4[%112, %120#1] {handshake.bb = 1 : ui32, handshake.name = "select20"} : <i1>, <i32>
    %126 = select %118#3[%113, %122#1] {handshake.bb = 1 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %127 = select %118#2[%114, %123] {handshake.bb = 1 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = true} : <>, <i1>
    %128 = xori %118#1, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "xori4"} : <i1>
    %129 = andi %128, %124 {handshake.bb = 1 : ui32, handshake.name = "andi5"} : <i1>
    %130 = ori %118#0, %129 {handshake.bb = 1 : ui32, handshake.name = "ori5"} : <i1>
    %131:5 = fork [5] %130 {handshake.bb = 1 : ui32, handshake.name = "fork31"} : <i1>
    %132 = subi %120#0, %122#0 {handshake.bb = 1 : ui32, handshake.name = "subi7"} : <i32>
    %133:2 = fork [2] %132 {handshake.bb = 1 : ui32, handshake.name = "fork32"} : <i32>
    %134 = addi %14#0, %46 {handshake.bb = 1 : ui32, handshake.name = "addi14"} : <i32>
    %135:2 = fork [2] %134 {handshake.bb = 1 : ui32, handshake.name = "fork33"} : <i32>
    %cs4_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs4_0"} : <>
    %cs4_0c = constant %cs4_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs4_0", value = 8 : i32} : <>, <i32>
    %136 = addi %12#0, %cs4_0c {handshake.bb = 1 : ui32, handshake.name = "addi15"} : <i32>
    %137 = cmpi slt, %133#1, %135#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi8"} : <i32>
    %138 = select %131#4[%125, %133#0] {handshake.bb = 1 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %139 = select %131#3[%126, %135#0] {handshake.bb = 1 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %140 = select %131#2[%127, %136] {handshake.bb = 1 : ui32, handshake.name = "select26"} : <i1>, <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = true} : <>, <i1>
    %141 = xori %131#1, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "xori5"} : <i1>
    %142 = andi %141, %137 {handshake.bb = 1 : ui32, handshake.name = "andi6"} : <i1>
    %143 = ori %131#0, %142 {handshake.bb = 1 : ui32, handshake.name = "ori6"} : <i1>
    %144:4 = fork [4] %143 {handshake.bb = 1 : ui32, handshake.name = "fork34"} : <i1>
    %trueResult_6, %falseResult_7 = cond_br %144#3, %140 {handshake.bb = 1 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %144#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_10, %falseResult_11 = cond_br %144#1, %138 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %144#0, %139 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %145 = mux %index_15 [%7, %trueResult_6] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %result_14, %index_15 = control_merge [%trueResult_0, %trueResult_8]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    sink %result_14 {handshake.name = "sink4"} : <>
    end {handshake.bb = 2 : ui32, handshake.name = "end0"} %145, %0#2 : <i32>, <>
  }
}

