module {
  handshake.func @gcd(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = cmpi eq, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %2, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %2, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br10"} : <i1>, <>
    %trueResult_2, %falseResult_3 = cond_br %2, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %3 = merge %falseResult_3 {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %4 = merge %falseResult {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%falseResult_1]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %5 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %6 = constant %5 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = 0 : i32} : <>, <i32>
    %7 = cmpi eq, %4, %6 {handshake.bb = 1 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_4, %falseResult_5 = cond_br %7, %3 {handshake.bb = 1 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_6, %falseResult_7 = cond_br %7, %result {handshake.bb = 1 : ui32, handshake.name = "cond_br13"} : <i1>, <>
    %trueResult_8, %falseResult_9 = cond_br %7, %4 {handshake.bb = 1 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %8 = merge %falseResult_5 {handshake.bb = 2 : ui32, handshake.name = "merge2"} : <i32>
    %9 = merge %falseResult_9 {handshake.bb = 2 : ui32, handshake.name = "merge3"} : <i32>
    %result_10, %index_11 = control_merge [%falseResult_7]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>] to <>, <i1>
    %10 = source {handshake.bb = 2 : ui32, handshake.name = "source2"} : <>
    %11 = constant %10 {handshake.bb = 2 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %12 = constant %result_10 {handshake.bb = 2 : ui32, handshake.name = "constant9", value = 0 : i32} : <>, <i32>
    %13 = ori %8, %9 {handshake.bb = 2 : ui32, handshake.name = "ori0"} : <i32>
    %14 = andi %13, %11 {handshake.bb = 2 : ui32, handshake.name = "andi0"} : <i32>
    %15 = cmpi eq, %14, %12 {handshake.bb = 2 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_12, %falseResult_13 = cond_br %15, %8 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %15, %9 {handshake.bb = 2 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %15, %12 {handshake.bb = 2 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %15, %result_10 {handshake.bb = 2 : ui32, handshake.name = "cond_br18"} : <i1>, <>
    %16 = mux %index_21 [%trueResult_12, %trueResult_22] {handshake.bb = 3 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %17 = mux %index_21 [%trueResult_14, %trueResult_24] {handshake.bb = 3 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %18 = mux %index_21 [%trueResult_16, %trueResult_26] {handshake.bb = 3 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %result_20, %index_21 = control_merge [%trueResult_18, %trueResult_28]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>, <>] to <>, <i1>
    %19 = source {handshake.bb = 3 : ui32, handshake.name = "source3"} : <>
    %20 = constant %19 {handshake.bb = 3 : ui32, handshake.name = "constant10", value = 1 : i32} : <>, <i32>
    %21 = source {handshake.bb = 3 : ui32, handshake.name = "source4"} : <>
    %22 = constant %21 {handshake.bb = 3 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %23 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %24 = constant %23 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 2 : i32} : <>, <i32>
    %25 = source {handshake.bb = 3 : ui32, handshake.name = "source6"} : <>
    %26 = constant %25 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 3 : i32} : <>, <i32>
    %27 = source {handshake.bb = 3 : ui32, handshake.name = "source7"} : <>
    %28 = constant %27 {handshake.bb = 3 : ui32, handshake.name = "constant14", value = 4 : i32} : <>, <i32>
    %29 = shrsi %16, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi0"} : <i32>
    %30 = shrsi %17, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi1"} : <i32>
    %31 = addi %18, %20 {handshake.bb = 3 : ui32, handshake.name = "addi0"} : <i32>
    %32 = ori %29, %30 {handshake.bb = 3 : ui32, handshake.name = "ori1"} : <i32>
    %33 = andi %32, %20 {handshake.bb = 3 : ui32, handshake.name = "andi1"} : <i32>
    %34 = cmpi eq, %33, %22 {handshake.bb = 3 : ui32, handshake.name = "cmpi3"} : <i32>
    %35 = shrsi %29, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi2"} : <i32>
    %36 = shrsi %30, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi3"} : <i32>
    %37 = addi %18, %24 {handshake.bb = 3 : ui32, handshake.name = "addi1"} : <i32>
    %38 = ori %35, %36 {handshake.bb = 3 : ui32, handshake.name = "ori2"} : <i32>
    %39 = andi %38, %20 {handshake.bb = 3 : ui32, handshake.name = "andi2"} : <i32>
    %40 = cmpi eq, %39, %22 {handshake.bb = 3 : ui32, handshake.name = "cmpi4"} : <i32>
    %41 = select %34[%35, %29] {handshake.bb = 3 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %42 = select %34[%36, %30] {handshake.bb = 3 : ui32, handshake.name = "select1"} : <i1>, <i32>
    %43 = select %34[%37, %31] {handshake.bb = 3 : ui32, handshake.name = "select2"} : <i1>, <i32>
    %44 = andi %34, %40 {handshake.bb = 3 : ui32, handshake.name = "andi17"} : <i1>
    %45 = shrsi %35, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi4"} : <i32>
    %46 = shrsi %36, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi5"} : <i32>
    %47 = addi %18, %26 {handshake.bb = 3 : ui32, handshake.name = "addi2"} : <i32>
    %48 = ori %45, %46 {handshake.bb = 3 : ui32, handshake.name = "ori3"} : <i32>
    %49 = andi %48, %20 {handshake.bb = 3 : ui32, handshake.name = "andi3"} : <i32>
    %50 = cmpi eq, %49, %22 {handshake.bb = 3 : ui32, handshake.name = "cmpi5"} : <i32>
    %51 = select %44[%45, %41] {handshake.bb = 3 : ui32, handshake.name = "select4"} : <i1>, <i32>
    %52 = select %44[%46, %42] {handshake.bb = 3 : ui32, handshake.name = "select5"} : <i1>, <i32>
    %53 = select %44[%47, %43] {handshake.bb = 3 : ui32, handshake.name = "select6"} : <i1>, <i32>
    %54 = andi %44, %50 {handshake.bb = 3 : ui32, handshake.name = "andi18"} : <i1>
    %55 = shrsi %45, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi6"} : <i32>
    %56 = shrsi %46, %20 {handshake.bb = 3 : ui32, handshake.name = "shrsi7"} : <i32>
    %57 = addi %18, %28 {handshake.bb = 3 : ui32, handshake.name = "addi3"} : <i32>
    %58 = ori %55, %56 {handshake.bb = 3 : ui32, handshake.name = "ori4"} : <i32>
    %59 = andi %58, %20 {handshake.bb = 3 : ui32, handshake.name = "andi4"} : <i32>
    %60 = cmpi eq, %59, %22 {handshake.bb = 3 : ui32, handshake.name = "cmpi6"} : <i32>
    %61 = select %54[%55, %51] {handshake.bb = 3 : ui32, handshake.name = "select8"} : <i1>, <i32>
    %62 = select %54[%56, %52] {handshake.bb = 3 : ui32, handshake.name = "select9"} : <i1>, <i32>
    %63 = select %54[%57, %53] {handshake.bb = 3 : ui32, handshake.name = "select10"} : <i1>, <i32>
    %64 = andi %54, %60 {handshake.bb = 3 : ui32, handshake.name = "andi19"} : <i1>
    %trueResult_22, %falseResult_23 = cond_br %64, %61 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_24, %falseResult_25 = cond_br %64, %62 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %64, %63 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %64, %result_20 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <>
    %65 = mux %index_31 [%falseResult_17, %falseResult_27] {handshake.bb = 4 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %66 = mux %index_31 [%falseResult_15, %falseResult_25] {handshake.bb = 4 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %67 = mux %index_31 [%falseResult_13, %falseResult_23] {handshake.bb = 4 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_30, %index_31 = control_merge [%falseResult_19, %falseResult_29]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>, <>] to <>, <i1>
    %68 = br %67 {handshake.bb = 4 : ui32, handshake.name = "br4"} : <i32>
    %69 = br %65 {handshake.bb = 4 : ui32, handshake.name = "br5"} : <i32>
    %70 = br %66 {handshake.bb = 4 : ui32, handshake.name = "br6"} : <i32>
    %71 = br %result_30 {handshake.bb = 4 : ui32, handshake.name = "br7"} : <>
    %72 = mux %index_33 [%68, %falseResult_43] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = mux %index_33 [%69, %falseResult_37] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %index_33 [%70, %falseResult_39] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %result_32, %index_33 = control_merge [%71, %falseResult_41]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %75 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %76 = constant %75 {handshake.bb = 5 : ui32, handshake.name = "constant15", value = true} : <>, <i1>
    %77 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %78 = constant %77 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 1 : i32} : <>, <i32>
    %79 = source {handshake.bb = 5 : ui32, handshake.name = "source10"} : <>
    %80 = constant %79 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 0 : i32} : <>, <i32>
    %81 = cmpi slt, %72, %78 {handshake.bb = 5 : ui32, handshake.name = "cmpi7"} : <i32>
    %82 = andi %72, %78 {handshake.bb = 5 : ui32, handshake.name = "andi5"} : <i32>
    %83 = cmpi ne, %82, %80 {handshake.bb = 5 : ui32, handshake.name = "cmpi8"} : <i32>
    %84 = ori %83, %81 {handshake.bb = 5 : ui32, handshake.name = "ori5"} : <i1>
    %85 = shrsi %72, %78 {handshake.bb = 5 : ui32, handshake.name = "shrsi8"} : <i32>
    %86 = cmpi slt, %85, %78 {handshake.bb = 5 : ui32, handshake.name = "cmpi9"} : <i32>
    %87 = andi %85, %78 {handshake.bb = 5 : ui32, handshake.name = "andi6"} : <i32>
    %88 = cmpi ne, %87, %80 {handshake.bb = 5 : ui32, handshake.name = "cmpi10"} : <i32>
    %89 = ori %88, %86 {handshake.bb = 5 : ui32, handshake.name = "ori6"} : <i1>
    %90 = shrsi %85, %78 {handshake.bb = 5 : ui32, handshake.name = "shrsi9"} : <i32>
    %91 = select %84[%72, %85] {handshake.bb = 5 : ui32, handshake.name = "select12"} : <i1>, <i32>
    %92 = select %84[%85, %90] {handshake.bb = 5 : ui32, handshake.name = "select13"} : <i1>, <i32>
    %93 = xori %84, %76 {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i1>
    %94 = andi %93, %89 {handshake.bb = 5 : ui32, handshake.name = "andi20"} : <i1>
    %95 = ori %84, %94 {handshake.bb = 5 : ui32, handshake.name = "ori17"} : <i1>
    %96 = cmpi slt, %90, %78 {handshake.bb = 5 : ui32, handshake.name = "cmpi11"} : <i32>
    %97 = andi %90, %78 {handshake.bb = 5 : ui32, handshake.name = "andi7"} : <i32>
    %98 = cmpi ne, %97, %80 {handshake.bb = 5 : ui32, handshake.name = "cmpi12"} : <i32>
    %99 = ori %98, %96 {handshake.bb = 5 : ui32, handshake.name = "ori7"} : <i1>
    %100 = shrsi %90, %78 {handshake.bb = 5 : ui32, handshake.name = "shrsi10"} : <i32>
    %101 = select %95[%91, %90] {handshake.bb = 5 : ui32, handshake.name = "select15"} : <i1>, <i32>
    %102 = select %95[%92, %100] {handshake.bb = 5 : ui32, handshake.name = "select16"} : <i1>, <i32>
    %103 = xori %95, %76 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i1>
    %104 = andi %103, %99 {handshake.bb = 5 : ui32, handshake.name = "andi21"} : <i1>
    %105 = ori %95, %104 {handshake.bb = 5 : ui32, handshake.name = "ori18"} : <i1>
    %106 = cmpi slt, %100, %78 {handshake.bb = 5 : ui32, handshake.name = "cmpi13"} : <i32>
    %107 = andi %100, %78 {handshake.bb = 5 : ui32, handshake.name = "andi8"} : <i32>
    %108 = cmpi ne, %107, %80 {handshake.bb = 5 : ui32, handshake.name = "cmpi14"} : <i32>
    %109 = ori %108, %106 {handshake.bb = 5 : ui32, handshake.name = "ori8"} : <i1>
    %110 = shrsi %100, %78 {handshake.bb = 5 : ui32, handshake.name = "shrsi11"} : <i32>
    %111 = select %105[%101, %100] {handshake.bb = 5 : ui32, handshake.name = "select18"} : <i1>, <i32>
    %112 = select %105[%102, %110] {handshake.bb = 5 : ui32, handshake.name = "select19"} : <i1>, <i32>
    %113 = xori %105, %76 {handshake.bb = 5 : ui32, handshake.name = "xori2"} : <i1>
    %114 = andi %113, %109 {handshake.bb = 5 : ui32, handshake.name = "andi22"} : <i1>
    %115 = ori %105, %114 {handshake.bb = 5 : ui32, handshake.name = "ori19"} : <i1>
    %trueResult_34, %falseResult_35 = cond_br %115, %111 {handshake.bb = 5 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %115, %73 {handshake.bb = 5 : ui32, handshake.name = "cond_br24"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %115, %74 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %115, %result_32 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <>
    %trueResult_42, %falseResult_43 = cond_br %115, %112 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %116 = merge %trueResult_34 {handshake.bb = 6 : ui32, handshake.name = "merge4"} : <i32>
    %117 = merge %trueResult_36 {handshake.bb = 6 : ui32, handshake.name = "merge5"} : <i32>
    %118 = merge %trueResult_38 {handshake.bb = 6 : ui32, handshake.name = "merge6"} : <i32>
    %result_44, %index_45 = control_merge [%trueResult_40]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>] to <>, <i1>
    %119 = br %118 {handshake.bb = 6 : ui32, handshake.name = "br8"} : <i32>
    %120 = br %117 {handshake.bb = 6 : ui32, handshake.name = "br9"} : <i32>
    %121 = br %116 {handshake.bb = 6 : ui32, handshake.name = "br10"} : <i32>
    %122 = br %result_44 {handshake.bb = 6 : ui32, handshake.name = "br11"} : <>
    %123 = mux %index_47 [%119, %falseResult_57] {handshake.bb = 7 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %index_47 [%120, %falseResult_51] {handshake.bb = 7 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %index_47 [%121, %falseResult_53] {handshake.bb = 7 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %result_46, %index_47 = control_merge [%122, %falseResult_55]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %126 = source {handshake.bb = 7 : ui32, handshake.name = "source11"} : <>
    %127 = constant %126 {handshake.bb = 7 : ui32, handshake.name = "constant18", value = true} : <>, <i1>
    %128 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %129 = constant %128 {handshake.bb = 7 : ui32, handshake.name = "constant19", value = 1 : i32} : <>, <i32>
    %130 = source {handshake.bb = 7 : ui32, handshake.name = "source13"} : <>
    %131 = constant %130 {handshake.bb = 7 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %132 = cmpi slt, %123, %129 {handshake.bb = 7 : ui32, handshake.name = "cmpi15"} : <i32>
    %133 = andi %123, %129 {handshake.bb = 7 : ui32, handshake.name = "andi9"} : <i32>
    %134 = cmpi ne, %133, %131 {handshake.bb = 7 : ui32, handshake.name = "cmpi16"} : <i32>
    %135 = ori %134, %132 {handshake.bb = 7 : ui32, handshake.name = "ori9"} : <i1>
    %136 = shrsi %123, %129 {handshake.bb = 7 : ui32, handshake.name = "shrsi12"} : <i32>
    %137 = cmpi slt, %136, %129 {handshake.bb = 7 : ui32, handshake.name = "cmpi17"} : <i32>
    %138 = andi %136, %129 {handshake.bb = 7 : ui32, handshake.name = "andi10"} : <i32>
    %139 = cmpi ne, %138, %131 {handshake.bb = 7 : ui32, handshake.name = "cmpi18"} : <i32>
    %140 = ori %139, %137 {handshake.bb = 7 : ui32, handshake.name = "ori10"} : <i1>
    %141 = shrsi %136, %129 {handshake.bb = 7 : ui32, handshake.name = "shrsi13"} : <i32>
    %142 = select %135[%123, %136] {handshake.bb = 7 : ui32, handshake.name = "select21"} : <i1>, <i32>
    %143 = select %135[%136, %141] {handshake.bb = 7 : ui32, handshake.name = "select22"} : <i1>, <i32>
    %144 = xori %135, %127 {handshake.bb = 7 : ui32, handshake.name = "xori3"} : <i1>
    %145 = andi %144, %140 {handshake.bb = 7 : ui32, handshake.name = "andi23"} : <i1>
    %146 = ori %135, %145 {handshake.bb = 7 : ui32, handshake.name = "ori20"} : <i1>
    %147 = cmpi slt, %141, %129 {handshake.bb = 7 : ui32, handshake.name = "cmpi19"} : <i32>
    %148 = andi %141, %129 {handshake.bb = 7 : ui32, handshake.name = "andi11"} : <i32>
    %149 = cmpi ne, %148, %131 {handshake.bb = 7 : ui32, handshake.name = "cmpi20"} : <i32>
    %150 = ori %149, %147 {handshake.bb = 7 : ui32, handshake.name = "ori11"} : <i1>
    %151 = shrsi %141, %129 {handshake.bb = 7 : ui32, handshake.name = "shrsi14"} : <i32>
    %152 = select %146[%142, %141] {handshake.bb = 7 : ui32, handshake.name = "select24"} : <i1>, <i32>
    %153 = select %146[%143, %151] {handshake.bb = 7 : ui32, handshake.name = "select25"} : <i1>, <i32>
    %154 = xori %146, %127 {handshake.bb = 7 : ui32, handshake.name = "xori4"} : <i1>
    %155 = andi %154, %150 {handshake.bb = 7 : ui32, handshake.name = "andi24"} : <i1>
    %156 = ori %146, %155 {handshake.bb = 7 : ui32, handshake.name = "ori21"} : <i1>
    %157 = cmpi slt, %151, %129 {handshake.bb = 7 : ui32, handshake.name = "cmpi21"} : <i32>
    %158 = andi %151, %129 {handshake.bb = 7 : ui32, handshake.name = "andi12"} : <i32>
    %159 = cmpi ne, %158, %131 {handshake.bb = 7 : ui32, handshake.name = "cmpi22"} : <i32>
    %160 = ori %159, %157 {handshake.bb = 7 : ui32, handshake.name = "ori12"} : <i1>
    %161 = shrsi %151, %129 {handshake.bb = 7 : ui32, handshake.name = "shrsi15"} : <i32>
    %162 = select %156[%152, %151] {handshake.bb = 7 : ui32, handshake.name = "select27"} : <i1>, <i32>
    %163 = select %156[%153, %161] {handshake.bb = 7 : ui32, handshake.name = "select28"} : <i1>, <i32>
    %164 = xori %156, %127 {handshake.bb = 7 : ui32, handshake.name = "xori5"} : <i1>
    %165 = andi %164, %160 {handshake.bb = 7 : ui32, handshake.name = "andi25"} : <i1>
    %166 = ori %156, %165 {handshake.bb = 7 : ui32, handshake.name = "ori22"} : <i1>
    %trueResult_48, %falseResult_49 = cond_br %166, %162 {handshake.bb = 7 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %166, %124 {handshake.bb = 7 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %166, %125 {handshake.bb = 7 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %166, %result_46 {handshake.bb = 7 : ui32, handshake.name = "cond_br31"} : <i1>, <>
    %trueResult_56, %falseResult_57 = cond_br %166, %163 {handshake.bb = 7 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %167 = merge %trueResult_48 {handshake.bb = 8 : ui32, handshake.name = "merge7"} : <i32>
    %168 = merge %trueResult_50 {handshake.bb = 8 : ui32, handshake.name = "merge8"} : <i32>
    %169 = merge %trueResult_52 {handshake.bb = 8 : ui32, handshake.name = "merge9"} : <i32>
    %result_58, %index_59 = control_merge [%trueResult_54]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>] to <>, <i1>
    %170 = source {handshake.bb = 8 : ui32, handshake.name = "source14"} : <>
    %171 = constant %170 {handshake.bb = 8 : ui32, handshake.name = "constant21", value = 0 : i32} : <>, <i32>
    %172 = cmpi eq, %169, %171 {handshake.bb = 8 : ui32, handshake.name = "cmpi23"} : <i32>
    %trueResult_60, %falseResult_61 = cond_br %172, %167 {handshake.bb = 8 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %172, %168 {handshake.bb = 8 : ui32, handshake.name = "cond_br34"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %172, %result_58 {handshake.bb = 8 : ui32, handshake.name = "cond_br35"} : <i1>, <>
    %trueResult_66, %falseResult_67 = cond_br %172, %169 {handshake.bb = 8 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %173 = merge %trueResult_82 {handshake.bb = 9 : ui32, handshake.name = "merge10"} : <i32>
    %174 = merge %trueResult_84 {handshake.bb = 9 : ui32, handshake.name = "merge11"} : <i32>
    %175 = merge %trueResult_86 {handshake.bb = 9 : ui32, handshake.name = "merge12"} : <i32>
    %176 = merge %trueResult_88 {handshake.bb = 9 : ui32, handshake.name = "merge13"} : <i32>
    %result_68, %index_69 = control_merge [%trueResult_90]  {handshake.bb = 9 : ui32, handshake.name = "control_merge8"} : [<>] to <>, <i1>
    %177 = source {handshake.bb = 9 : ui32, handshake.name = "source15"} : <>
    %178 = constant %177 {handshake.bb = 9 : ui32, handshake.name = "constant22", value = 0 : i32} : <>, <i32>
    %179 = cmpi slt, %175, %176 {handshake.bb = 9 : ui32, handshake.name = "cmpi24"} : <i32>
    %180 = select %179[%175, %176] {handshake.bb = 9 : ui32, handshake.name = "select30"} : <i1>, <i32>
    %181 = cmpi eq, %173, %178 {handshake.bb = 9 : ui32, handshake.name = "cmpi25"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %181, %180 {handshake.bb = 9 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %181, %174 {handshake.bb = 9 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %181, %result_68 {handshake.bb = 9 : ui32, handshake.name = "cond_br39"} : <i1>, <>
    %trueResult_76, %falseResult_77 = cond_br %181, %173 {handshake.bb = 9 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %182 = mux %index_79 [%falseResult_67, %falseResult_77] {handshake.bb = 10 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %183 = mux %index_79 [%falseResult_61, %falseResult_71] {handshake.bb = 10 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %184 = mux %index_79 [%falseResult_63, %falseResult_73] {handshake.bb = 10 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_78, %index_79 = control_merge [%falseResult_65, %falseResult_75]  {handshake.bb = 10 : ui32, handshake.name = "control_merge9"} : [<>, <>] to <>, <i1>
    %185 = source {handshake.bb = 10 : ui32, handshake.name = "source16"} : <>
    %186 = constant %185 {handshake.bb = 10 : ui32, handshake.name = "constant23", value = -1 : i32} : <>, <i32>
    %187 = source {handshake.bb = 10 : ui32, handshake.name = "source17"} : <>
    %188 = constant %187 {handshake.bb = 10 : ui32, handshake.name = "constant24", value = 0 : i32} : <>, <i32>
    %189 = subi %182, %183 {handshake.bb = 10 : ui32, handshake.name = "subi0"} : <i32>
    %190 = cmpi sgt, %189, %186 {handshake.bb = 10 : ui32, handshake.name = "cmpi26"} : <i32>
    %191 = subi %188, %189 {handshake.bb = 10 : ui32, handshake.name = "subi1"} : <i32>
    %192 = select %190[%189, %191] {handshake.bb = 10 : ui32, handshake.name = "select31"} : <i1>, <i32>
    %193 = br %192 {handshake.bb = 10 : ui32, handshake.name = "br12"} : <i32>
    %194 = br %184 {handshake.bb = 10 : ui32, handshake.name = "br13"} : <i32>
    %195 = br %182 {handshake.bb = 10 : ui32, handshake.name = "br14"} : <i32>
    %196 = br %183 {handshake.bb = 10 : ui32, handshake.name = "br15"} : <i32>
    %197 = br %result_78 {handshake.bb = 10 : ui32, handshake.name = "br16"} : <>
    %198 = mux %index_81 [%193, %falseResult_93] {handshake.bb = 11 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %199 = mux %index_81 [%194, %falseResult_85] {handshake.bb = 11 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %200 = mux %index_81 [%195, %falseResult_87] {handshake.bb = 11 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %201 = mux %index_81 [%196, %falseResult_89] {handshake.bb = 11 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %result_80, %index_81 = control_merge [%197, %falseResult_91]  {handshake.bb = 11 : ui32, handshake.name = "control_merge10"} : [<>, <>] to <>, <i1>
    %202 = source {handshake.bb = 11 : ui32, handshake.name = "source18"} : <>
    %203 = constant %202 {handshake.bb = 11 : ui32, handshake.name = "constant25", value = true} : <>, <i1>
    %204 = source {handshake.bb = 11 : ui32, handshake.name = "source19"} : <>
    %205 = constant %204 {handshake.bb = 11 : ui32, handshake.name = "constant26", value = 1 : i32} : <>, <i32>
    %206 = source {handshake.bb = 11 : ui32, handshake.name = "source20"} : <>
    %207 = constant %206 {handshake.bb = 11 : ui32, handshake.name = "constant27", value = 0 : i32} : <>, <i32>
    %208 = cmpi slt, %198, %205 {handshake.bb = 11 : ui32, handshake.name = "cmpi27"} : <i32>
    %209 = andi %198, %205 {handshake.bb = 11 : ui32, handshake.name = "andi13"} : <i32>
    %210 = cmpi ne, %209, %207 {handshake.bb = 11 : ui32, handshake.name = "cmpi28"} : <i32>
    %211 = ori %210, %208 {handshake.bb = 11 : ui32, handshake.name = "ori13"} : <i1>
    %212 = shrsi %198, %205 {handshake.bb = 11 : ui32, handshake.name = "shrsi16"} : <i32>
    %213 = cmpi slt, %212, %205 {handshake.bb = 11 : ui32, handshake.name = "cmpi29"} : <i32>
    %214 = andi %212, %205 {handshake.bb = 11 : ui32, handshake.name = "andi14"} : <i32>
    %215 = cmpi ne, %214, %207 {handshake.bb = 11 : ui32, handshake.name = "cmpi30"} : <i32>
    %216 = ori %215, %213 {handshake.bb = 11 : ui32, handshake.name = "ori14"} : <i1>
    %217 = shrsi %212, %205 {handshake.bb = 11 : ui32, handshake.name = "shrsi17"} : <i32>
    %218 = select %211[%198, %212] {handshake.bb = 11 : ui32, handshake.name = "select32"} : <i1>, <i32>
    %219 = select %211[%212, %217] {handshake.bb = 11 : ui32, handshake.name = "select33"} : <i1>, <i32>
    %220 = xori %211, %203 {handshake.bb = 11 : ui32, handshake.name = "xori6"} : <i1>
    %221 = andi %220, %216 {handshake.bb = 11 : ui32, handshake.name = "andi26"} : <i1>
    %222 = ori %211, %221 {handshake.bb = 11 : ui32, handshake.name = "ori23"} : <i1>
    %223 = cmpi slt, %217, %205 {handshake.bb = 11 : ui32, handshake.name = "cmpi31"} : <i32>
    %224 = andi %217, %205 {handshake.bb = 11 : ui32, handshake.name = "andi15"} : <i32>
    %225 = cmpi ne, %224, %207 {handshake.bb = 11 : ui32, handshake.name = "cmpi32"} : <i32>
    %226 = ori %225, %223 {handshake.bb = 11 : ui32, handshake.name = "ori15"} : <i1>
    %227 = shrsi %217, %205 {handshake.bb = 11 : ui32, handshake.name = "shrsi18"} : <i32>
    %228 = select %222[%218, %217] {handshake.bb = 11 : ui32, handshake.name = "select35"} : <i1>, <i32>
    %229 = select %222[%219, %227] {handshake.bb = 11 : ui32, handshake.name = "select36"} : <i1>, <i32>
    %230 = xori %222, %203 {handshake.bb = 11 : ui32, handshake.name = "xori7"} : <i1>
    %231 = andi %230, %226 {handshake.bb = 11 : ui32, handshake.name = "andi27"} : <i1>
    %232 = ori %222, %231 {handshake.bb = 11 : ui32, handshake.name = "ori24"} : <i1>
    %233 = cmpi slt, %227, %205 {handshake.bb = 11 : ui32, handshake.name = "cmpi33"} : <i32>
    %234 = andi %227, %205 {handshake.bb = 11 : ui32, handshake.name = "andi16"} : <i32>
    %235 = cmpi ne, %234, %207 {handshake.bb = 11 : ui32, handshake.name = "cmpi34"} : <i32>
    %236 = ori %235, %233 {handshake.bb = 11 : ui32, handshake.name = "ori16"} : <i1>
    %237 = shrsi %227, %205 {handshake.bb = 11 : ui32, handshake.name = "shrsi19"} : <i32>
    %238 = select %232[%228, %227] {handshake.bb = 11 : ui32, handshake.name = "select38"} : <i1>, <i32>
    %239 = select %232[%229, %237] {handshake.bb = 11 : ui32, handshake.name = "select39"} : <i1>, <i32>
    %240 = xori %232, %203 {handshake.bb = 11 : ui32, handshake.name = "xori8"} : <i1>
    %241 = andi %240, %236 {handshake.bb = 11 : ui32, handshake.name = "andi28"} : <i1>
    %242 = ori %232, %241 {handshake.bb = 11 : ui32, handshake.name = "ori25"} : <i1>
    %trueResult_82, %falseResult_83 = cond_br %242, %238 {handshake.bb = 11 : ui32, handshake.name = "cond_br41"} : <i1>, <i32>
    %trueResult_84, %falseResult_85 = cond_br %242, %199 {handshake.bb = 11 : ui32, handshake.name = "cond_br42"} : <i1>, <i32>
    %trueResult_86, %falseResult_87 = cond_br %242, %200 {handshake.bb = 11 : ui32, handshake.name = "cond_br43"} : <i1>, <i32>
    %trueResult_88, %falseResult_89 = cond_br %242, %201 {handshake.bb = 11 : ui32, handshake.name = "cond_br44"} : <i1>, <i32>
    %trueResult_90, %falseResult_91 = cond_br %242, %result_80 {handshake.bb = 11 : ui32, handshake.name = "cond_br45"} : <i1>, <>
    %trueResult_92, %falseResult_93 = cond_br %242, %239 {handshake.bb = 11 : ui32, handshake.name = "cond_br46"} : <i1>, <i32>
    %243 = mux %index_95 [%trueResult_60, %trueResult_70] {handshake.bb = 12 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %244 = mux %index_95 [%trueResult_62, %trueResult_72] {handshake.bb = 12 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %result_94, %index_95 = control_merge [%trueResult_64, %trueResult_74]  {handshake.bb = 12 : ui32, handshake.name = "control_merge11"} : [<>, <>] to <>, <i1>
    %245 = shli %243, %244 {handshake.bb = 12 : ui32, handshake.name = "shli0"} : <i32>
    %246 = br %245 {handshake.bb = 12 : ui32, handshake.name = "br17"} : <i32>
    %247 = br %result_94 {handshake.bb = 12 : ui32, handshake.name = "br18"} : <>
    %248 = mux %index_97 [%trueResult, %trueResult_4, %246] {handshake.bb = 13 : ui32, handshake.name = "mux21"} : <i2>, [<i32>, <i32>, <i32>] to <i32>
    %result_96, %index_97 = control_merge [%trueResult_0, %trueResult_6, %247]  {handshake.bb = 13 : ui32, handshake.name = "control_merge12"} : [<>, <>, <>] to <>, <i2>
    end {handshake.bb = 13 : ui32, handshake.name = "end0"} %248, %arg2 : <i32>, <>
  }
}

