module {
  handshake.func @iterative_sqrt(%arg0: !handshake.channel<i32>, %arg1: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["n", "start"], resNames = ["out0", "end"]} {
    %0:4 = fork [4] %arg1 {handshake.bb = 0 : ui32, handshake.name = "fork0"} : <>
    %1:2 = fork [2] %arg0 {handshake.bb = 0 : ui32, handshake.name = "fork1"} : <i32>
    %2 = constant %0#3 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %3 = cmpi slt, %1#1, %2 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %4:3 = fork [3] %3 {handshake.bb = 0 : ui32, handshake.name = "fork2"} : <i1>
    %trueResult, %falseResult = cond_br %4#2, %1#0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %5:2 = fork [2] %falseResult {handshake.bb = 0 : ui32, handshake.name = "fork3"} : <i32>
    %trueResult_0, %falseResult_1 = cond_br %4#1, %0#2 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <>
    %6 = constant %0#0 {handshake.bb = 0 : ui32, handshake.name = "constant1", value = false} : <>, <i1>
    %trueResult_2, %falseResult_3 = cond_br %4#0, %6 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <i1>
    sink %trueResult_2 {handshake.name = "sink0"} : <i1>
    %7 = extui %falseResult_3 {handshake.bb = 0 : ui32, handshake.name = "extui0"} : <i1> to <i32>
    %8 = mux %14#0 [%5#1, %falseResult_39] {handshake.bb = 1 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %9:2 = fork [2] %8 {handshake.bb = 1 : ui32, handshake.name = "fork4"} : <i32>
    %10 = mux %14#1 [%7, %falseResult_43] {handshake.bb = 1 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %11:2 = fork [2] %10 {handshake.bb = 1 : ui32, handshake.name = "fork5"} : <i32>
    %12 = mux %14#2 [%5#0, %falseResult_45] {handshake.bb = 1 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %13:2 = fork [2] %12 {handshake.bb = 1 : ui32, handshake.name = "fork6"} : <i32>
    %result, %index = control_merge [%falseResult_1, %falseResult_41]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>, <>] to <>, <i1>
    %14:3 = fork [3] %index {handshake.bb = 1 : ui32, handshake.name = "fork7"} : <i1>
    %15 = source {handshake.bb = 1 : ui32, handshake.name = "source0"} : <>
    %16 = constant %15 {handshake.bb = 1 : ui32, handshake.name = "constant3", value = 1 : i32} : <>, <i32>
    %17 = addi %11#1, %9#1 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %18 = shrsi %17, %16 {handshake.bb = 1 : ui32, handshake.name = "shrsi0"} : <i32>
    %19:3 = fork [3] %18 {handshake.bb = 1 : ui32, handshake.name = "fork8"} : <i32>
    %20 = muli %19#1, %19#2 {handshake.bb = 1 : ui32, handshake.name = "muli0"} : <i32>
    %21 = cmpi eq, %20, %13#1 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %22:5 = fork [5] %21 {handshake.bb = 1 : ui32, handshake.name = "fork9"} : <i1>
    %trueResult_4, %falseResult_5 = cond_br %22#4, %19#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %22#3, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br9"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %22#2, %13#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    sink %trueResult_8 {handshake.name = "sink1"} : <i32>
    %trueResult_10, %falseResult_11 = cond_br %22#1, %9#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    sink %trueResult_10 {handshake.name = "sink2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %22#0, %11#0 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    sink %trueResult_12 {handshake.name = "sink3"} : <i32>
    %23 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge0"} : <i32>
    %24:2 = fork [2] %23 {handshake.bb = 2 : ui32, handshake.name = "fork10"} : <i32>
    %25 = merge %falseResult_11 {handshake.bb = 2 : ui32, handshake.name = "merge1"} : <i32>
    %26 = merge %falseResult_13 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %27 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %28:4 = fork [4] %27 {handshake.bb = 2 : ui32, handshake.name = "fork11"} : <i32>
    %result_14, %index_15 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    sink %index_15 {handshake.name = "sink4"} : <i1>
    %29 = source {handshake.bb = 2 : ui32, handshake.name = "source1"} : <>
    %30 = constant %29 {handshake.bb = 2 : ui32, handshake.name = "constant4", value = -1 : i32} : <>, <i32>
    %31 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %32 = constant %31 {handshake.bb = 2 : ui32, handshake.name = "constant5", value = 1 : i32} : <>, <i32>
    %33 = muli %28#2, %28#3 {handshake.bb = 2 : ui32, handshake.name = "muli1"} : <i32>
    %34 = cmpi slt, %33, %24#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %35:2 = fork [2] %34 {handshake.bb = 2 : ui32, handshake.name = "fork12"} : <i1>
    %36 = addi %28#1, %32 {handshake.bb = 2 : ui32, handshake.name = "addi1"} : <i32>
    %37 = addi %28#0, %30 {handshake.bb = 2 : ui32, handshake.name = "addi2"} : <i32>
    %38 = select %35#1[%36, %26] {handshake.bb = 2 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %39:2 = fork [2] %38 {handshake.bb = 2 : ui32, handshake.name = "fork13"} : <i32>
    %40 = select %35#0[%25, %37] {handshake.bb = 2 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %41:2 = fork [2] %40 {handshake.bb = 2 : ui32, handshake.name = "fork14"} : <i32>
    %42 = cmpi sgt, %39#1, %41#1 {handshake.bb = 2 : ui32, handshake.name = "cmpi3"} : <i32>
    %43:4 = fork [4] %42 {handshake.bb = 2 : ui32, handshake.name = "fork15"} : <i1>
    %trueResult_16, %falseResult_17 = cond_br %43#3, %41#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %43#2, %result_14 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <>
    %trueResult_20, %falseResult_21 = cond_br %43#1, %24#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    sink %trueResult_20 {handshake.name = "sink5"} : <i32>
    %trueResult_22, %falseResult_23 = cond_br %43#0, %39#0 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    sink %trueResult_22 {handshake.name = "sink6"} : <i32>
    %44 = merge %falseResult_21 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %45:2 = fork [2] %44 {handshake.bb = 3 : ui32, handshake.name = "fork16"} : <i32>
    %46 = merge %falseResult_23 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %47:2 = fork [2] %46 {handshake.bb = 3 : ui32, handshake.name = "fork17"} : <i32>
    %48 = merge %falseResult_17 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %49:2 = fork [2] %48 {handshake.bb = 3 : ui32, handshake.name = "fork18"} : <i32>
    %result_24, %index_25 = control_merge [%falseResult_19]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    sink %index_25 {handshake.name = "sink7"} : <i1>
    %50 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %51 = constant %50 {handshake.bb = 3 : ui32, handshake.name = "constant6", value = 1 : i32} : <>, <i32>
    %52 = addi %47#1, %49#1 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %53 = shrsi %52, %51 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %54:3 = fork [3] %53 {handshake.bb = 3 : ui32, handshake.name = "fork19"} : <i32>
    %55 = muli %54#1, %54#2 {handshake.bb = 3 : ui32, handshake.name = "muli2"} : <i32>
    %56 = cmpi eq, %55, %45#1 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %57:5 = fork [5] %56 {handshake.bb = 3 : ui32, handshake.name = "fork20"} : <i1>
    %trueResult_26, %falseResult_27 = cond_br %57#4, %54#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %57#3, %result_24 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %trueResult_30, %falseResult_31 = cond_br %57#2, %45#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    sink %trueResult_30 {handshake.name = "sink8"} : <i32>
    %trueResult_32, %falseResult_33 = cond_br %57#1, %47#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    sink %trueResult_32 {handshake.name = "sink9"} : <i32>
    %trueResult_34, %falseResult_35 = cond_br %57#0, %49#0 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    sink %trueResult_34 {handshake.name = "sink10"} : <i32>
    %58 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge7"} : <i32>
    %59:2 = fork [2] %58 {handshake.bb = 4 : ui32, handshake.name = "fork21"} : <i32>
    %60 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %61 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %62 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %63:4 = fork [4] %62 {handshake.bb = 4 : ui32, handshake.name = "fork22"} : <i32>
    %result_36, %index_37 = control_merge [%falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    sink %index_37 {handshake.name = "sink11"} : <i1>
    %64 = source {handshake.bb = 4 : ui32, handshake.name = "source4"} : <>
    %65 = constant %64 {handshake.bb = 4 : ui32, handshake.name = "constant7", value = -1 : i32} : <>, <i32>
    %66 = source {handshake.bb = 4 : ui32, handshake.name = "source5"} : <>
    %67 = constant %66 {handshake.bb = 4 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %68 = muli %63#2, %63#3 {handshake.bb = 4 : ui32, handshake.name = "muli3"} : <i32>
    %69 = cmpi slt, %68, %59#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi5"} : <i32>
    %70:2 = fork [2] %69 {handshake.bb = 4 : ui32, handshake.name = "fork23"} : <i1>
    %71 = addi %63#1, %67 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %72 = addi %63#0, %65 {handshake.bb = 4 : ui32, handshake.name = "addi5"} : <i32>
    %73 = select %70#1[%71, %60] {handshake.bb = 4 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %74:2 = fork [2] %73 {handshake.bb = 4 : ui32, handshake.name = "fork24"} : <i32>
    %75 = select %70#0[%61, %72] {handshake.bb = 4 : ui32, handshake.name = "select3"} : <i1>, <i32>
    %76:2 = fork [2] %75 {handshake.bb = 4 : ui32, handshake.name = "fork25"} : <i32>
    %77 = cmpi sgt, %74#1, %76#1 {handshake.bb = 4 : ui32, handshake.name = "cmpi6"} : <i32>
    %78:4 = fork [4] %77 {handshake.bb = 4 : ui32, handshake.name = "fork26"} : <i1>
    %trueResult_38, %falseResult_39 = cond_br %78#3, %76#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %78#2, %result_36 {handshake.bb = 4 : ui32, handshake.name = "cond_br23"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %78#1, %74#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    sink %trueResult_42 {handshake.name = "sink12"} : <i32>
    %trueResult_44, %falseResult_45 = cond_br %78#0, %59#0 {handshake.bb = 4 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    sink %trueResult_44 {handshake.name = "sink13"} : <i32>
    %79 = mux %index_47 [%trueResult, %trueResult_4, %trueResult_16, %trueResult_26, %trueResult_38] {handshake.bb = 5 : ui32, handshake.name = "mux3"} : <i3>, [<i32>, <i32>, <i32>, <i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%trueResult_0, %trueResult_6, %trueResult_18, %trueResult_28, %trueResult_40]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>, <>, <>, <>] to <>, <i3>
    sink %result_46 {handshake.name = "sink14"} : <>
    end {handshake.bb = 5 : ui32, handshake.name = "end0"} %79, %0#1 : <i32>, <>
  }
}

