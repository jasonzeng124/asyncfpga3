module {
  handshake.func @iterative_division(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["dividend", "divisor", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg2 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %4 = cmpi eq, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:4 = fork [4] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = true} : <>, <i1>
    %trueResult, %falseResult = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br3"} : <i1>, <i1>
    sink %falseResult {handshake.name = "sink0"} : <i1>
    %7 = extsi %trueResult {handshake.bb = 0 : ui32, handshake.name = "extsi0"} : <i1> to <i32>
    %trueResult_0, %falseResult_1 = cond_br %5#3, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br4"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %5#2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %trueResult_2 {handshake.name = "sink1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %5#1, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %trueResult_4 {handshake.name = "sink2"} : <i32>
    %8 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %9:4 = fork [4] %8 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %10 = merge %falseResult_5 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %11:4 = fork [4] %10 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    sink %index {handshake.name = "sink3"} : <i1>
    %12:3 = fork [3] %result {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <>
    %16 = constant %12#2 {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 0 : i32} : <>, <i32>
    %17:2 = fork [2] %16 {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i32>
    %cs0_1s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_1"} : <>
    %cs0_1c = constant %cs0_1s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_1", value = -1 : i32} : <>, <i32>
    %18 = cmpi sgt, %9#3, %cs0_1c {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %19 = subi %17#1, %9#2 {handshake.bb = 1 : ui32, handshake.name = "subi0"} : <i32>
    %20 = select %18[%9#1, %19] {handshake.bb = 1 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %21:2 = fork [2] %20 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %cs0_0s = source {handshake.bb = 1 : ui32, handshake.name = "source_cs0_0"} : <>
    %cs0_0c = constant %cs0_0s {handshake.bb = 1 : ui32, handshake.name = "constant_cs0_0", value = -1 : i32} : <>, <i32>
    %22 = cmpi sgt, %11#3, %cs0_0c {handshake.bb = 1 : ui32, handshake.name = "cmpi2"} : <i32>
    %23 = subi %17#0, %11#2 {handshake.bb = 1 : ui32, handshake.name = "subi1"} : <i32>
    %24 = select %22[%11#1, %23] {handshake.bb = 1 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %25:2 = fork [2] %24 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i32>
    %26 = cmpi slt, %21#1, %25#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi3"} : <i32>
    %27:6 = fork [6] %26 {handshake.bb = 1 : ui32, handshake.name = "fork10"} : <i1>
    %28 = constant %12#0 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = false} : <>, <i1>
    %trueResult_6, %falseResult_7 = cond_br %27#0, %28 {handshake.bb = 1 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %29 = extui %falseResult_7 {handshake.bb = 1 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %30 = extui %trueResult_6 {handshake.bb = 1 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_8, %falseResult_9 = cond_br %27#5, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %27#4, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %27#3, %12#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_14, %falseResult_15 = cond_br %27#2, %21#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_14 {handshake.name = "sink4"} : <i32>
    %trueResult_16, %falseResult_17 = cond_br %27#1, %25#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_16 {handshake.name = "sink5"} : <i32>
    %31 = mux %38#0 [%falseResult_15, %falseResult_29] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %38#1 [%29, %falseResult_31] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %33:4 = fork [4] %32 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %34 = mux %38#2 [%falseResult_9, %falseResult_23] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %35 = mux %38#3 [%falseResult_11, %falseResult_25] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %36 = mux %38#4 [%falseResult_17, %falseResult_33] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %37:10 = fork [10] %36 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i32>
    %result_18, %index_19 = control_merge [%falseResult_13, %falseResult_27]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %38:5 = fork [5] %index_19 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i1>
    %42 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %43 = constant %42 {handshake.bb = 2 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %44 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %45 = constant %44 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 2 : i32} : <>, <i32>
    %46 = source {handshake.bb = 2 : ui32, handshake.name = "source5"} : <>
    %47 = constant %46 {handshake.bb = 2 : ui32, handshake.name = "constant12", value = 3 : i32} : <>, <i32>
    %48 = source {handshake.bb = 2 : ui32, handshake.name = "source6"} : <>
    %49 = constant %48 {handshake.bb = 2 : ui32, handshake.name = "constant13", value = 4 : i32} : <>, <i32>
    %50 = subi %31, %37#9 {handshake.bb = 2 : ui32, handshake.name = "subi2"} : <i32>
    %51:3 = fork [3] %50 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i32>
    %52 = addi %33#3, %43 {handshake.bb = 2 : ui32, handshake.name = "addi0"} : <i32>
    %53 = cmpi slt, %51#2, %37#8 {handshake.bb = 2 : ui32, handshake.name = "cmpi4"} : <i32>
    %54:2 = fork [2] %53 {handshake.bb = 2 : ui32, handshake.name = "fork16"} : <i1>
    %55 = subi %51#1, %37#7 {handshake.bb = 2 : ui32, handshake.name = "subi3"} : <i32>
    %56:2 = fork [2] %55 {handshake.bb = 2 : ui32, handshake.name = "fork17"} : <i32>
    %57 = addi %33#2, %45 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %58 = cmpi slt, %56#1, %37#6 {handshake.bb = 2 : ui32, handshake.name = "cmpi5"} : <i32>
    %59 = select %54#1[%52, %57] {handshake.bb = 2 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %60 = cmpi sge, %51#0, %37#5 {handshake.bb = 2 : ui32, handshake.name = "cmpi9"} : <i32>
    %61 = andi %60, %58 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i1>
    %62 = ori %54#0, %61 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i1>
    %63:3 = fork [3] %62 {handshake.bb = 2 : ui32, handshake.name = "fork18"} : <i1>
    %64 = subi %56#0, %37#4 {handshake.bb = 2 : ui32, handshake.name = "subi4"} : <i32>
    %65:2 = fork [2] %64 {handshake.bb = 2 : ui32, handshake.name = "fork19"} : <i32>
    %66 = addi %33#1, %47 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %67 = cmpi slt, %65#1, %37#3 {handshake.bb = 2 : ui32, handshake.name = "cmpi6"} : <i32>
    %68 = select %63#2[%59, %66] {handshake.bb = 2 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %cs1_1s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_1"} : <>
    %cs1_1c = constant %cs1_1s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_1", value = true} : <>, <i1>
    %69 = xori %63#1, %cs1_1c {handshake.bb = 2 : ui32, handshake.name = "xori1"} : <i1>
    %70 = andi %69, %67 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i1>
    %71 = ori %63#0, %70 {handshake.bb = 2 : ui32, handshake.name = "ori1"} : <i1>
    %72:3 = fork [3] %71 {handshake.bb = 2 : ui32, handshake.name = "fork20"} : <i1>
    %73 = subi %65#0, %37#2 {handshake.bb = 2 : ui32, handshake.name = "subi5"} : <i32>
    %74:2 = fork [2] %73 {handshake.bb = 2 : ui32, handshake.name = "fork21"} : <i32>
    %75 = addi %33#0, %49 {handshake.bb = 2 : ui32, handshake.name = "addi3"} : <i32>
    %76:2 = fork [2] %75 {handshake.bb = 2 : ui32, handshake.name = "fork22"} : <i32>
    %77 = cmpi slt, %74#1, %37#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi7"} : <i32>
    %78 = select %72#2[%68, %76#1] {handshake.bb = 2 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %cs1_0s = source {handshake.bb = 2 : ui32, handshake.name = "source_cs1_0"} : <>
    %cs1_0c = constant %cs1_0s {handshake.bb = 2 : ui32, handshake.name = "constant_cs1_0", value = true} : <>, <i1>
    %79 = xori %72#1, %cs1_0c {handshake.bb = 2 : ui32, handshake.name = "xori2"} : <i1>
    %80 = andi %79, %77 {handshake.bb = 2 : ui32, handshake.name = "andi2"} : <i1>
    %81 = ori %72#0, %80 {handshake.bb = 2 : ui32, handshake.name = "ori2"} : <i1>
    %82:7 = fork [7] %81 {handshake.bb = 2 : ui32, handshake.name = "fork23"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %82#6, %78 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink6"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %82#5, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %82#4, %35 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %82#3, %result_18 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_28, %falseResult_29 = cond_br %82#2, %74#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink7"} : <i32>
    %trueResult_30, %falseResult_31 = cond_br %82#1, %76#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink8"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %82#0, %37#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink9"} : <i32>
    %83 = mux %87#0 [%30, %trueResult_20] {handshake.bb = 3 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %84:2 = fork [2] %83 {handshake.bb = 3 : ui32, handshake.name = "fork24"} : <i32>
    %85 = mux %87#1 [%trueResult_8, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %86 = mux %87#2 [%trueResult_10, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %result_34, %index_35 = control_merge [%trueResult_12, %trueResult_26]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %87:3 = fork [3] %index_35 {handshake.bb = 3 : ui32, handshake.name = "fork25"} : <i1>
    %91 = xori %85, %86 {handshake.bb = 3 : ui32, handshake.name = "xori0"} : <i32>
    %cs2_1s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_1"} : <>
    %cs2_1c = constant %cs2_1s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_1", value = 0 : i32} : <>, <i32>
    %92 = cmpi slt, %91, %cs2_1c {handshake.bb = 3 : ui32, handshake.name = "cmpi8"} : <i32>
    %cs2_0s = source {handshake.bb = 3 : ui32, handshake.name = "source_cs2_0"} : <>
    %cs2_0c = constant %cs2_0s {handshake.bb = 3 : ui32, handshake.name = "constant_cs2_0", value = 0 : i32} : <>, <i32>
    %93 = subi %cs2_0c, %84#1 {handshake.bb = 3 : ui32, handshake.name = "subi6"} : <i32>
    %94 = select %92[%93, %84#0] {handshake.bb = 3 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %95 = br %94 {handshake.bb = 3 : ui32, handshake.name = "br1"} : <i32>
    %96 = br %result_34 {handshake.bb = 3 : ui32, handshake.name = "br2"} : <>
    %97 = mux %index_37 [%7, %95] {handshake.bb = 4 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%trueResult_0, %96]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    sink %result_36 {handshake.name = "sink10"} : <>
    end {handshake.bb = 4 : ui32, handshake.name = "end0"} %97, %0#1 : <i32>, <>
  }
}

