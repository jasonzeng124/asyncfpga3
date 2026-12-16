module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <>
    %9 = mux %14#0 [%trueResult, %trueResult_42] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = true} : <>, <i1>
    %13 = mux %14#1 [%8, %trueResult_44] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_46]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %18 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant15", value = false} : <>, <i1>
    %19 = cmpi eq, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <>
    %21 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %24 = constant %27#1 {handshake.bb = 2 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %25 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %28 = andi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %31#0, %22#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#2, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %32 = mux %35#0 [%trueResult_12, %trueResult_30] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %35#1 [%trueResult_14, %trueResult_32] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %trueResult_34]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:2 = fork [2] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37:2 = fork [2] %36 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %39 = constant %38 {handshake.bb = 3 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %40:2 = fork [2] %39 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %41 = shrsi %32, %40#1 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %42:2 = fork [2] %41 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %43 = trunci %42#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %44 = constant %37#1 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = -1 : i2} : <>, <i2>
    %45 = addi %34#1, %40#0 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %46 = andi %43, %44 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %47 = constant %37#0 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %48 = cmpi eq, %46, %47 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %49:4 = fork [4] %48 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %trueResult_20, %falseResult_21 = cond_br %49#0, %34#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %49#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %49#2, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %49#3, %45 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink3"} : <i32>
    %50 = merge %trueResult_20 {handshake.bb = 4 : ui32, handshake.name = "merge2"} : <i32>
    %51 = merge %trueResult_22 {handshake.bb = 4 : ui32, handshake.name = "merge3"} : <i32>
    %result_28, %index_29 = control_merge [%trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_29 {handshake.name = "sink4"} : <i1>
    %52 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %53 = constant %52 {handshake.bb = 4 : ui32, handshake.name = "constant9", value = 2 : i32} : <>, <i32>
    %54 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %55:2 = fork [2] %54 {handshake.bb = 4 : ui32, handshake.name = "fork15"} : <>
    %56 = source {handshake.bb = 4 : ui32, handshake.name = "source8"} : <>
    %57 = constant %56 {handshake.bb = 4 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %58 = shrsi %51, %57 {handshake.bb = 4 : ui32, handshake.name = "shrsi1"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork16"} : <i32>
    %60 = trunci %59#0 {handshake.bb = 4 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %61 = constant %55#1 {handshake.bb = 4 : ui32, handshake.name = "constant20", value = -1 : i2} : <>, <i2>
    %62 = addi %50, %53 {handshake.bb = 4 : ui32, handshake.name = "addi1"} : <i32>
    %63 = andi %60, %61 {handshake.bb = 4 : ui32, handshake.name = "andi3"} : <i2>
    %64 = constant %55#0 {handshake.bb = 4 : ui32, handshake.name = "constant21", value = -1 : i2} : <>, <i2>
    %65 = cmpi eq, %63, %64 {handshake.bb = 4 : ui32, handshake.name = "cmpi4"} : <i2>
    %66:3 = fork [3] %65 {handshake.bb = 4 : ui32, handshake.name = "fork17"} : <i1>
    %trueResult_30, %falseResult_31 = cond_br %66#0, %59#1 {handshake.bb = 4 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %66#1, %62 {handshake.bb = 4 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %66#2, %result_28 {handshake.bb = 4 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %67 = mux %69#0 [%falseResult_15, %falseResult_27, %falseResult_33] {handshake.bb = 5 : ui32, handshake.name = "mux4"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %68 = mux %69#1 [%falseResult_13, %falseResult_23, %falseResult_31] {handshake.bb = 5 : ui32, handshake.name = "mux5"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_36, %index_37 = control_merge [%falseResult_17, %falseResult_25, %falseResult_35]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>] to <>, <i2>
    %69:2 = fork [2] %index_37 {handshake.bb = 5 : ui32, handshake.name = "fork18"} : <i2>
    %70 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %71 = constant %70 {handshake.bb = 5 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %72 = addi %68, %71 {handshake.bb = 5 : ui32, handshake.name = "addi2"} : <i32>
    %73 = br %67 {handshake.bb = 5 : ui32, handshake.name = "br2"} : <i32>
    %74 = br %72 {handshake.bb = 5 : ui32, handshake.name = "br3"} : <i32>
    %75 = br %result_36 {handshake.bb = 5 : ui32, handshake.name = "br4"} : <>
    %76 = merge %trueResult_4 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %77 = merge %trueResult_6 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %result_38, %index_39 = control_merge [%trueResult_8]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    sink %index_39 {handshake.name = "sink5"} : <i1>
    %78 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %79 = constant %78 {handshake.bb = 6 : ui32, handshake.name = "constant13", value = 1 : i32} : <>, <i32>
    %80 = shrsi %76, %79 {handshake.bb = 6 : ui32, handshake.name = "shrsi2"} : <i32>
    %81 = br %77 {handshake.bb = 6 : ui32, handshake.name = "br5"} : <i32>
    %82 = br %80 {handshake.bb = 6 : ui32, handshake.name = "br6"} : <i32>
    %83 = br %result_38 {handshake.bb = 6 : ui32, handshake.name = "br7"} : <>
    %84 = mux %87#0 [%73, %81] {handshake.bb = 7 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %85 = mux %87#1 [%74, %82] {handshake.bb = 7 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %86:2 = fork [2] %85 {handshake.bb = 7 : ui32, handshake.name = "fork19"} : <i32>
    %result_40, %index_41 = control_merge [%75, %83]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %87:2 = fork [2] %index_41 {handshake.bb = 7 : ui32, handshake.name = "fork20"} : <i1>
    %88 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %89 = constant %88 {handshake.bb = 7 : ui32, handshake.name = "constant14", value = 1 : i32} : <>, <i32>
    %90:2 = fork [2] %89 {handshake.bb = 7 : ui32, handshake.name = "fork21"} : <i32>
    %91 = addi %84, %90#1 {handshake.bb = 7 : ui32, handshake.name = "addi3"} : <i32>
    %92 = cmpi sgt, %86#1, %90#0 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %93:3 = fork [3] %92 {handshake.bb = 7 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_42, %falseResult_43 = cond_br %93#2, %86#0 {handshake.bb = 7 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    sink %falseResult_43 {handshake.name = "sink6"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %93#1, %91 {handshake.bb = 7 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_46, %falseResult_47 = cond_br %93#0, %result_40 {handshake.bb = 7 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %94 = mux %index_49 [%7, %falseResult_45] {handshake.bb = 8 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_48, %index_49 = control_merge [%falseResult_3, %falseResult_47]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    sink %result_48 {handshake.name = "sink7"} : <>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %94, %0#1 : <i32>, <>
  }
}

