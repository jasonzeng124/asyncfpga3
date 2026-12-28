module {
  handshake.func @branchloop(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:3 = fork [3] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %3 = constant %2 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 1 : i32} : <>, <i32>
    %4 = cmpi sgt, %1#1, %3 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %5:3 = fork [3] %4 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %5#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    sink %falseResult {handshake.name = "sink0"} : <i32>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = false} : <>, <i1>
    %trueResult_0, %falseResult_1 = cond_br %5#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i1>
    %7 = extui %falseResult_1 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = extui %trueResult_0 {handshake.bb = 0 : ui32, handshake.name = "extui1"} : <i1> to <i32>
    %trueResult_2, %falseResult_3 = cond_br %5#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %9 = mux %14#0 [%trueResult, %trueResult_36] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %10:2 = fork [2] %9 {handshake.bb = 1 : ui32, handshake.name = "fork3"} : <i32>
    %11 = trunci %10#0 {handshake.bb = 1 : ui32, handshake.name = "trunci0"} : <i32> to <i1>
    %12 = constant %16 {handshake.bb = 1 : ui32, handshake.name = "constant4", value = true} : <>, <i1>
    %13 = mux %14#1 [%8, %trueResult_38] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %result, %index = control_merge [%trueResult_2, %trueResult_40]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:2 = fork [2] %index {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %16 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %17 = andi %11, %12 {handshake.bb = 1 : ui32, handshake.name = "andi0"} : <i1>
    %18 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant13", value = false} : <>, <i1>
    %19 = cmpi eq, %17, %18 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i1>
    %20:3 = fork [3] %19 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %20#0, %10#1 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %20#1, %13 {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_8, %falseResult_9 = cond_br %20#2, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %21 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %22:2 = fork [2] %21 {handshake.bb = 2 : ui32, handshake.name = "fork6"} : <i32>
    %23 = trunci %22#0 {handshake.bb = 2 : ui32, handshake.name = "trunci1"} : <i32> to <i2>
    %24 = constant %27#1 {handshake.bb = 2 : ui32, handshake.name = "constant14", value = -1 : i2} : <>, <i2>
    %25 = merge %falseResult_7 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_9]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_11 {handshake.name = "sink1"} : <i1>
    %26 = source {handshake.bb = 2 : ui32, handshake.name = "source3"} : <>
    %27:2 = fork [2] %26 {handshake.bb = 2 : ui32, handshake.name = "fork7"} : <>
    %28 = andi %23, %24 {handshake.bb = 2 : ui32, handshake.name = "andi1"} : <i2>
    %29 = constant %27#0 {handshake.bb = 2 : ui32, handshake.name = "constant15", value = -1 : i2} : <>, <i2>
    %30 = cmpi eq, %28, %29 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i2>
    %31:3 = fork [3] %30 {handshake.bb = 2 : ui32, handshake.name = "fork8"} : <i1>
    %trueResult_12, %falseResult_13 = cond_br %31#0, %22#1 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %31#1, %25 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %31#2, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %32 = mux %35#0 [%trueResult_12, %falseResult_27] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %35#1 [%trueResult_14, %falseResult_29] {handshake.bb = 3 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %34:2 = fork [2] %33 {handshake.bb = 3 : ui32, handshake.name = "fork9"} : <i32>
    %result_18, %index_19 = control_merge [%trueResult_16, %falseResult_25]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %35:2 = fork [2] %index_19 {handshake.bb = 3 : ui32, handshake.name = "fork10"} : <i1>
    %36 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %37 = constant %36 {handshake.bb = 3 : ui32, handshake.name = "constant7", value = 2 : i32} : <>, <i32>
    %38 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %39:4 = fork [4] %38 {handshake.bb = 3 : ui32, handshake.name = "fork11"} : <>
    %40 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %41 = constant %40 {handshake.bb = 3 : ui32, handshake.name = "constant9", value = 1 : i32} : <>, <i32>
    %42:3 = fork [3] %41 {handshake.bb = 3 : ui32, handshake.name = "fork12"} : <i32>
    %43 = shrsi %32, %42#2 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %44:3 = fork [3] %43 {handshake.bb = 3 : ui32, handshake.name = "fork13"} : <i32>
    %45 = trunci %44#0 {handshake.bb = 3 : ui32, handshake.name = "trunci2"} : <i32> to <i2>
    %46 = constant %39#1 {handshake.bb = 3 : ui32, handshake.name = "constant16", value = -1 : i2} : <>, <i2>
    %47 = addi %34#1, %42#1 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %48 = andi %45, %46 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i2>
    %49 = constant %39#0 {handshake.bb = 3 : ui32, handshake.name = "constant17", value = -1 : i2} : <>, <i2>
    %50 = cmpi ne, %48, %49 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i2>
    %51:3 = fork [3] %50 {handshake.bb = 3 : ui32, handshake.name = "fork14"} : <i1>
    %52 = shrsi %44#2, %42#0 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %53:3 = fork [3] %52 {handshake.bb = 3 : ui32, handshake.name = "fork15"} : <i32>
    %54 = trunci %53#0 {handshake.bb = 3 : ui32, handshake.name = "trunci3"} : <i32> to <i2>
    %55 = constant %39#3 {handshake.bb = 3 : ui32, handshake.name = "constant18", value = -1 : i2} : <>, <i2>
    %56 = addi %34#0, %37 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %57:2 = fork [2] %56 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %58 = andi %54, %55 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i2>
    %59 = constant %39#2 {handshake.bb = 3 : ui32, handshake.name = "constant19", value = -1 : i2} : <>, <i2>
    %60 = cmpi ne, %58, %59 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i2>
    %61 = ori %51#0, %60 {handshake.bb = 3 : ui32, handshake.name = "ori0"} : <i1>
    %62:5 = fork [5] %61 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i1>
    %63 = select %51#1[%47, %57#1] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %64 = select %51#2[%44#1, %53#2] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %62#4, %63 {handshake.bb = 3 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    sink %falseResult_21 {handshake.name = "sink2"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %62#3, %64 {handshake.bb = 3 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %falseResult_23 {handshake.name = "sink3"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %62#2, %result_18 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <>
    %trueResult_26, %falseResult_27 = cond_br %62#1, %53#1 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    sink %trueResult_26 {handshake.name = "sink4"} : <i32>
    %trueResult_28, %falseResult_29 = cond_br %62#0, %57#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    sink %trueResult_28 {handshake.name = "sink5"} : <i32>
    %65 = mux %67#0 [%falseResult_15, %trueResult_20] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %67#1 [%falseResult_13, %trueResult_22] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_17, %trueResult_24]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %67:2 = fork [2] %index_31 {handshake.bb = 4 : ui32, handshake.name = "fork18"} : <i1>
    %68 = source {handshake.bb = 4 : ui32, handshake.name = "source7"} : <>
    %69 = constant %68 {handshake.bb = 4 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %70 = addi %66, %69 {handshake.bb = 4 : ui32, handshake.name = "addi2"} : <i32>
    %71 = br %65 {handshake.bb = 4 : ui32, handshake.name = "br2"} : <i32>
    %72 = br %70 {handshake.bb = 4 : ui32, handshake.name = "br3"} : <i32>
    %73 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <>
    %74 = merge %trueResult_4 {handshake.bb = 5 : ui32, handshake.name = "merge2"} : <i32>
    %75 = merge %trueResult_6 {handshake.bb = 5 : ui32, handshake.name = "merge3"} : <i32>
    %result_32, %index_33 = control_merge [%trueResult_8]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>] to <>, <i1>
    sink %index_33 {handshake.name = "sink6"} : <i1>
    %76 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %77 = constant %76 {handshake.bb = 5 : ui32, handshake.name = "constant11", value = 1 : i32} : <>, <i32>
    %78 = shrsi %74, %77 {handshake.bb = 5 : ui32, handshake.name = "shrsi2"} : <i32>
    %79 = br %75 {handshake.bb = 5 : ui32, handshake.name = "br5"} : <i32>
    %80 = br %78 {handshake.bb = 5 : ui32, handshake.name = "br6"} : <i32>
    %81 = br %result_32 {handshake.bb = 5 : ui32, handshake.name = "br7"} : <>
    %82 = mux %85#0 [%71, %79] {handshake.bb = 6 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %83 = mux %85#1 [%72, %80] {handshake.bb = 6 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %84:2 = fork [2] %83 {handshake.bb = 6 : ui32, handshake.name = "fork19"} : <i32>
    %result_34, %index_35 = control_merge [%73, %81]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %85:2 = fork [2] %index_35 {handshake.bb = 6 : ui32, handshake.name = "fork20"} : <i1>
    %86 = source {handshake.bb = 6 : ui32, handshake.name = "source9"} : <>
    %87 = constant %86 {handshake.bb = 6 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %88:2 = fork [2] %87 {handshake.bb = 6 : ui32, handshake.name = "fork21"} : <i32>
    %89 = addi %82, %88#1 {handshake.bb = 6 : ui32, handshake.name = "addi3"} : <i32>
    %90 = cmpi sgt, %84#1, %88#0 {handshake.bb = 6 : ui32, handshake.name = "cmpi5"} : <i32>
    %91:3 = fork [3] %90 {handshake.bb = 6 : ui32, handshake.name = "fork22"} : <i1>
    %trueResult_36, %falseResult_37 = cond_br %91#2, %84#0 {handshake.bb = 6 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %falseResult_37 {handshake.name = "sink7"} : <i32>
    %trueResult_38, %falseResult_39 = cond_br %91#1, %89 {handshake.bb = 6 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %91#0, %result_34 {handshake.bb = 6 : ui32, handshake.name = "cond_br21"} : <i1>, <>
    %92 = mux %index_43 [%7, %falseResult_39] {handshake.bb = 7 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_42, %index_43 = control_merge [%falseResult_3, %falseResult_41]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    sink %result_42 {handshake.name = "sink8"} : <>
    end {handshake.bb = 7 : ui32, handshake.name = "end0"} %92, %0#1 : <i32>, <>
  }
}

