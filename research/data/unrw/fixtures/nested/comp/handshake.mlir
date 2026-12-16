module {
  handshake.func @nested(%arg0: !handshake.channel<i32>, %arg1: !handshake.channel<i32>, %arg2: !handshake.control<>, ...) -> (!handshake.channel<i32>, !handshake.control<>) attributes {argNames = ["a", "b", "start"], resNames = ["out0", "end"]} {
    %0 = source {handshake.bb = 0 : ui32, handshake.name = "source0"} : <>
    %1 = constant %0 {handshake.bb = 0 : ui32, handshake.name = "constant0", value = 0 : i32} : <>, <i32>
    %2 = constant %arg2 {handshake.bb = 0 : ui32, handshake.name = "constant2", value = 1 : i32} : <>, <i32>
    %3 = cmpi sgt, %arg0, %1 {handshake.bb = 0 : ui32, handshake.name = "cmpi0"} : <i32>
    %trueResult, %falseResult = cond_br %3, %arg0 {handshake.bb = 0 : ui32, handshake.name = "cond_br5"} : <i1>, <i32>
    %trueResult_0, %falseResult_1 = cond_br %3, %arg1 {handshake.bb = 0 : ui32, handshake.name = "cond_br6"} : <i1>, <i32>
    %trueResult_2, %falseResult_3 = cond_br %3, %arg2 {handshake.bb = 0 : ui32, handshake.name = "cond_br7"} : <i1>, <>
    %trueResult_4, %falseResult_5 = cond_br %3, %2 {handshake.bb = 0 : ui32, handshake.name = "cond_br8"} : <i1>, <i32>
    %4 = merge %trueResult {handshake.bb = 1 : ui32, handshake.name = "merge0"} : <i32>
    %5 = merge %trueResult_0 {handshake.bb = 1 : ui32, handshake.name = "merge1"} : <i32>
    %result, %index = control_merge [%trueResult_2]  {handshake.bb = 1 : ui32, handshake.name = "control_merge0"} : [<>] to <>, <i1>
    %6 = source {handshake.bb = 1 : ui32, handshake.name = "source1"} : <>
    %7 = constant %6 {handshake.bb = 1 : ui32, handshake.name = "constant6", value = 2 : i32} : <>, <i32>
    %8 = source {handshake.bb = 1 : ui32, handshake.name = "source2"} : <>
    %9 = constant %8 {handshake.bb = 1 : ui32, handshake.name = "constant7", value = -2 : i32} : <>, <i32>
    %10 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant8", value = 1 : i32} : <>, <i32>
    %11 = source {handshake.bb = 1 : ui32, handshake.name = "source3"} : <>
    %12 = constant %11 {handshake.bb = 1 : ui32, handshake.name = "constant9", value = -1 : i32} : <>, <i32>
    %13 = constant %result {handshake.bb = 1 : ui32, handshake.name = "constant10", value = 0 : i32} : <>, <i32>
    %14 = addi %5, %12 {handshake.bb = 1 : ui32, handshake.name = "addi0"} : <i32>
    %15 = shrui %5, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui0"} : <i32>
    %16 = shli %15, %10 {handshake.bb = 1 : ui32, handshake.name = "shli0"} : <i32>
    %17 = addi %16, %9 {handshake.bb = 1 : ui32, handshake.name = "addi1"} : <i32>
    %18 = shrui %17, %10 {handshake.bb = 1 : ui32, handshake.name = "shrui1"} : <i32>
    %19 = shli %18, %10 {handshake.bb = 1 : ui32, handshake.name = "shli1"} : <i32>
    %20 = addi %19, %7 {handshake.bb = 1 : ui32, handshake.name = "addi2"} : <i32>
    %21 = addi %4, %12 {handshake.bb = 1 : ui32, handshake.name = "addi3"} : <i32>
    %22 = br %13 {handshake.bb = 1 : ui32, handshake.name = "br3"} : <i32>
    %23 = br %10 {handshake.bb = 1 : ui32, handshake.name = "br4"} : <i32>
    %24 = br %5 {handshake.bb = 1 : ui32, handshake.name = "br5"} : <i32>
    %25 = br %14 {handshake.bb = 1 : ui32, handshake.name = "br6"} : <i32>
    %26 = br %20 {handshake.bb = 1 : ui32, handshake.name = "br7"} : <i32>
    %27 = br %21 {handshake.bb = 1 : ui32, handshake.name = "br8"} : <i32>
    %28 = br %result {handshake.bb = 1 : ui32, handshake.name = "br9"} : <>
    %29 = mux %index_7 [%22, %trueResult_70] {handshake.bb = 2 : ui32, handshake.name = "mux0"} : <i1>, [<i32>, <i32>] to <i32>
    %30 = mux %index_7 [%23, %trueResult_72] {handshake.bb = 2 : ui32, handshake.name = "mux1"} : <i1>, [<i32>, <i32>] to <i32>
    %31 = mux %index_7 [%24, %trueResult_74] {handshake.bb = 2 : ui32, handshake.name = "mux2"} : <i1>, [<i32>, <i32>] to <i32>
    %32 = mux %index_7 [%25, %trueResult_76] {handshake.bb = 2 : ui32, handshake.name = "mux3"} : <i1>, [<i32>, <i32>] to <i32>
    %33 = mux %index_7 [%26, %trueResult_78] {handshake.bb = 2 : ui32, handshake.name = "mux4"} : <i1>, [<i32>, <i32>] to <i32>
    %34 = mux %index_7 [%27, %trueResult_80] {handshake.bb = 2 : ui32, handshake.name = "mux5"} : <i1>, [<i32>, <i32>] to <i32>
    %result_6, %index_7 = control_merge [%28, %trueResult_82]  {handshake.bb = 2 : ui32, handshake.name = "control_merge1"} : [<>, <>] to <>, <i1>
    %35 = source {handshake.bb = 2 : ui32, handshake.name = "source4"} : <>
    %36 = constant %35 {handshake.bb = 2 : ui32, handshake.name = "constant11", value = 0 : i32} : <>, <i32>
    %37 = cmpi sgt, %31, %36 {handshake.bb = 2 : ui32, handshake.name = "cmpi1"} : <i32>
    %trueResult_8, %falseResult_9 = cond_br %37, %31 {handshake.bb = 2 : ui32, handshake.name = "cond_br9"} : <i1>, <i32>
    %trueResult_10, %falseResult_11 = cond_br %37, %32 {handshake.bb = 2 : ui32, handshake.name = "cond_br10"} : <i1>, <i32>
    %trueResult_12, %falseResult_13 = cond_br %37, %33 {handshake.bb = 2 : ui32, handshake.name = "cond_br11"} : <i1>, <i32>
    %trueResult_14, %falseResult_15 = cond_br %37, %34 {handshake.bb = 2 : ui32, handshake.name = "cond_br12"} : <i1>, <i32>
    %trueResult_16, %falseResult_17 = cond_br %37, %29 {handshake.bb = 2 : ui32, handshake.name = "cond_br13"} : <i1>, <i32>
    %trueResult_18, %falseResult_19 = cond_br %37, %30 {handshake.bb = 2 : ui32, handshake.name = "cond_br14"} : <i1>, <i32>
    %trueResult_20, %falseResult_21 = cond_br %37, %result_6 {handshake.bb = 2 : ui32, handshake.name = "cond_br15"} : <i1>, <>
    %38 = merge %trueResult_8 {handshake.bb = 3 : ui32, handshake.name = "merge2"} : <i32>
    %39 = merge %trueResult_10 {handshake.bb = 3 : ui32, handshake.name = "merge3"} : <i32>
    %40 = merge %trueResult_12 {handshake.bb = 3 : ui32, handshake.name = "merge4"} : <i32>
    %41 = merge %trueResult_14 {handshake.bb = 3 : ui32, handshake.name = "merge5"} : <i32>
    %42 = merge %trueResult_16 {handshake.bb = 3 : ui32, handshake.name = "merge6"} : <i32>
    %43 = merge %trueResult_18 {handshake.bb = 3 : ui32, handshake.name = "merge7"} : <i32>
    %result_22, %index_23 = control_merge [%trueResult_20]  {handshake.bb = 3 : ui32, handshake.name = "control_merge2"} : [<>] to <>, <i1>
    %44 = source {handshake.bb = 3 : ui32, handshake.name = "source5"} : <>
    %45 = constant %44 {handshake.bb = 3 : ui32, handshake.name = "constant12", value = 1 : i32} : <>, <i32>
    %46 = constant %result_22 {handshake.bb = 3 : ui32, handshake.name = "constant13", value = 0 : i32} : <>, <i32>
    %47 = andi %38, %45 {handshake.bb = 3 : ui32, handshake.name = "andi0"} : <i32>
    %48 = cmpi ult, %39, %45 {handshake.bb = 3 : ui32, handshake.name = "cmpi2"} : <i32>
    %trueResult_24, %falseResult_25 = cond_br %48, %46 {handshake.bb = 3 : ui32, handshake.name = "cond_br16"} : <i1>, <i32>
    %trueResult_26, %falseResult_27 = cond_br %48, %43 {handshake.bb = 3 : ui32, handshake.name = "cond_br17"} : <i1>, <i32>
    %trueResult_28, %falseResult_29 = cond_br %48, %38 {handshake.bb = 3 : ui32, handshake.name = "cond_br18"} : <i1>, <i32>
    %trueResult_30, %falseResult_31 = cond_br %48, %39 {handshake.bb = 3 : ui32, handshake.name = "cond_br19"} : <i1>, <i32>
    %trueResult_32, %falseResult_33 = cond_br %48, %40 {handshake.bb = 3 : ui32, handshake.name = "cond_br20"} : <i1>, <i32>
    %trueResult_34, %falseResult_35 = cond_br %48, %41 {handshake.bb = 3 : ui32, handshake.name = "cond_br21"} : <i1>, <i32>
    %trueResult_36, %falseResult_37 = cond_br %48, %42 {handshake.bb = 3 : ui32, handshake.name = "cond_br22"} : <i1>, <i32>
    %trueResult_38, %falseResult_39 = cond_br %48, %47 {handshake.bb = 3 : ui32, handshake.name = "cond_br23"} : <i1>, <i32>
    %trueResult_40, %falseResult_41 = cond_br %48, %result_22 {handshake.bb = 3 : ui32, handshake.name = "cond_br24"} : <i1>, <>
    %49 = merge %falseResult_29 {handshake.bb = 4 : ui32, handshake.name = "merge8"} : <i32>
    %50 = merge %falseResult_31 {handshake.bb = 4 : ui32, handshake.name = "merge9"} : <i32>
    %51 = merge %falseResult_33 {handshake.bb = 4 : ui32, handshake.name = "merge10"} : <i32>
    %52 = merge %falseResult_35 {handshake.bb = 4 : ui32, handshake.name = "merge11"} : <i32>
    %53 = merge %falseResult_37 {handshake.bb = 4 : ui32, handshake.name = "merge12"} : <i32>
    %54 = merge %falseResult_27 {handshake.bb = 4 : ui32, handshake.name = "merge13"} : <i32>
    %55 = merge %falseResult_39 {handshake.bb = 4 : ui32, handshake.name = "merge14"} : <i32>
    %result_42, %index_43 = control_merge [%falseResult_41]  {handshake.bb = 4 : ui32, handshake.name = "control_merge3"} : [<>] to <>, <i1>
    %56 = source {handshake.bb = 4 : ui32, handshake.name = "source6"} : <>
    %57 = constant %56 {handshake.bb = 4 : ui32, handshake.name = "constant14", value = -2 : i32} : <>, <i32>
    %58 = constant %result_42 {handshake.bb = 4 : ui32, handshake.name = "constant15", value = 0 : i32} : <>, <i32>
    %59 = subi %49, %55 {handshake.bb = 4 : ui32, handshake.name = "subi0"} : <i32>
    %60 = addi %59, %57 {handshake.bb = 4 : ui32, handshake.name = "addi4"} : <i32>
    %61 = br %58 {handshake.bb = 4 : ui32, handshake.name = "br10"} : <i32>
    %62 = br %54 {handshake.bb = 4 : ui32, handshake.name = "br11"} : <i32>
    %63 = br %49 {handshake.bb = 4 : ui32, handshake.name = "br12"} : <i32>
    %64 = br %50 {handshake.bb = 4 : ui32, handshake.name = "br13"} : <i32>
    %65 = br %51 {handshake.bb = 4 : ui32, handshake.name = "br14"} : <i32>
    %66 = br %52 {handshake.bb = 4 : ui32, handshake.name = "br15"} : <i32>
    %67 = br %53 {handshake.bb = 4 : ui32, handshake.name = "br16"} : <i32>
    %68 = br %55 {handshake.bb = 4 : ui32, handshake.name = "br17"} : <i32>
    %69 = br %60 {handshake.bb = 4 : ui32, handshake.name = "br18"} : <i32>
    %70 = br %result_42 {handshake.bb = 4 : ui32, handshake.name = "br19"} : <>
    %71 = mux %index_45 [%61, %trueResult_46] {handshake.bb = 5 : ui32, handshake.name = "mux6"} : <i1>, [<i32>, <i32>] to <i32>
    %72 = mux %index_45 [%62, %trueResult_48] {handshake.bb = 5 : ui32, handshake.name = "mux7"} : <i1>, [<i32>, <i32>] to <i32>
    %73 = mux %index_45 [%63, %trueResult_50] {handshake.bb = 5 : ui32, handshake.name = "mux8"} : <i1>, [<i32>, <i32>] to <i32>
    %74 = mux %index_45 [%64, %trueResult_52] {handshake.bb = 5 : ui32, handshake.name = "mux9"} : <i1>, [<i32>, <i32>] to <i32>
    %75 = mux %index_45 [%65, %trueResult_54] {handshake.bb = 5 : ui32, handshake.name = "mux10"} : <i1>, [<i32>, <i32>] to <i32>
    %76 = mux %index_45 [%66, %trueResult_56] {handshake.bb = 5 : ui32, handshake.name = "mux11"} : <i1>, [<i32>, <i32>] to <i32>
    %77 = mux %index_45 [%67, %trueResult_58] {handshake.bb = 5 : ui32, handshake.name = "mux12"} : <i1>, [<i32>, <i32>] to <i32>
    %78 = mux %index_45 [%68, %trueResult_60] {handshake.bb = 5 : ui32, handshake.name = "mux13"} : <i1>, [<i32>, <i32>] to <i32>
    %79 = mux %index_45 [%69, %trueResult_62] {handshake.bb = 5 : ui32, handshake.name = "mux14"} : <i1>, [<i32>, <i32>] to <i32>
    %result_44, %index_45 = control_merge [%70, %trueResult_64]  {handshake.bb = 5 : ui32, handshake.name = "control_merge4"} : [<>, <>] to <>, <i1>
    %80 = source {handshake.bb = 5 : ui32, handshake.name = "source7"} : <>
    %81 = constant %80 {handshake.bb = 5 : ui32, handshake.name = "constant16", value = 3 : i32} : <>, <i32>
    %82 = source {handshake.bb = 5 : ui32, handshake.name = "source8"} : <>
    %83 = constant %82 {handshake.bb = 5 : ui32, handshake.name = "constant17", value = 2 : i32} : <>, <i32>
    %84 = source {handshake.bb = 5 : ui32, handshake.name = "source9"} : <>
    %85 = constant %84 {handshake.bb = 5 : ui32, handshake.name = "constant18", value = 1 : i32} : <>, <i32>
    %86 = shli %72, %81 {handshake.bb = 5 : ui32, handshake.name = "shli2"} : <i32>
    %87 = xori %72, %86 {handshake.bb = 5 : ui32, handshake.name = "xori0"} : <i32>
    %88 = addi %87, %77 {handshake.bb = 5 : ui32, handshake.name = "addi5"} : <i32>
    %89 = addi %88, %71 {handshake.bb = 5 : ui32, handshake.name = "addi6"} : <i32>
    %90 = addi %71, %85 {handshake.bb = 5 : ui32, handshake.name = "addi7"} : <i32>
    %91 = shli %89, %81 {handshake.bb = 5 : ui32, handshake.name = "shli3"} : <i32>
    %92 = xori %89, %91 {handshake.bb = 5 : ui32, handshake.name = "xori1"} : <i32>
    %93 = addi %92, %77 {handshake.bb = 5 : ui32, handshake.name = "addi8"} : <i32>
    %94 = addi %93, %90 {handshake.bb = 5 : ui32, handshake.name = "addi9"} : <i32>
    %95 = addi %71, %83 {handshake.bb = 5 : ui32, handshake.name = "addi10"} : <i32>
    %96 = cmpi ne, %71, %79 {handshake.bb = 5 : ui32, handshake.name = "cmpi3"} : <i32>
    %trueResult_46, %falseResult_47 = cond_br %96, %95 {handshake.bb = 5 : ui32, handshake.name = "cond_br25"} : <i1>, <i32>
    %trueResult_48, %falseResult_49 = cond_br %96, %94 {handshake.bb = 5 : ui32, handshake.name = "cond_br26"} : <i1>, <i32>
    %trueResult_50, %falseResult_51 = cond_br %96, %73 {handshake.bb = 5 : ui32, handshake.name = "cond_br27"} : <i1>, <i32>
    %trueResult_52, %falseResult_53 = cond_br %96, %74 {handshake.bb = 5 : ui32, handshake.name = "cond_br28"} : <i1>, <i32>
    %trueResult_54, %falseResult_55 = cond_br %96, %75 {handshake.bb = 5 : ui32, handshake.name = "cond_br29"} : <i1>, <i32>
    %trueResult_56, %falseResult_57 = cond_br %96, %76 {handshake.bb = 5 : ui32, handshake.name = "cond_br30"} : <i1>, <i32>
    %trueResult_58, %falseResult_59 = cond_br %96, %77 {handshake.bb = 5 : ui32, handshake.name = "cond_br31"} : <i1>, <i32>
    %trueResult_60, %falseResult_61 = cond_br %96, %78 {handshake.bb = 5 : ui32, handshake.name = "cond_br32"} : <i1>, <i32>
    %trueResult_62, %falseResult_63 = cond_br %96, %79 {handshake.bb = 5 : ui32, handshake.name = "cond_br33"} : <i1>, <i32>
    %trueResult_64, %falseResult_65 = cond_br %96, %result_44 {handshake.bb = 5 : ui32, handshake.name = "cond_br34"} : <i1>, <>
    %97 = mux %index_67 [%trueResult_24, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux15"} : <i1>, [<i32>, <i32>] to <i32>
    %98 = mux %index_67 [%trueResult_24, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux16"} : <i1>, [<i32>, <i32>] to <i32>
    %99 = mux %index_67 [%trueResult_26, %falseResult_49] {handshake.bb = 6 : ui32, handshake.name = "mux17"} : <i1>, [<i32>, <i32>] to <i32>
    %100 = mux %index_67 [%trueResult_28, %falseResult_51] {handshake.bb = 6 : ui32, handshake.name = "mux18"} : <i1>, [<i32>, <i32>] to <i32>
    %101 = mux %index_67 [%trueResult_30, %falseResult_53] {handshake.bb = 6 : ui32, handshake.name = "mux19"} : <i1>, [<i32>, <i32>] to <i32>
    %102 = mux %index_67 [%trueResult_32, %falseResult_55] {handshake.bb = 6 : ui32, handshake.name = "mux20"} : <i1>, [<i32>, <i32>] to <i32>
    %103 = mux %index_67 [%trueResult_34, %falseResult_57] {handshake.bb = 6 : ui32, handshake.name = "mux21"} : <i1>, [<i32>, <i32>] to <i32>
    %104 = mux %index_67 [%trueResult_36, %falseResult_59] {handshake.bb = 6 : ui32, handshake.name = "mux22"} : <i1>, [<i32>, <i32>] to <i32>
    %105 = mux %index_67 [%trueResult_38, %falseResult_61] {handshake.bb = 6 : ui32, handshake.name = "mux23"} : <i1>, [<i32>, <i32>] to <i32>
    %result_66, %index_67 = control_merge [%trueResult_40, %falseResult_65]  {handshake.bb = 6 : ui32, handshake.name = "control_merge5"} : [<>, <>] to <>, <i1>
    %106 = source {handshake.bb = 6 : ui32, handshake.name = "source10"} : <>
    %107 = constant %106 {handshake.bb = 6 : ui32, handshake.name = "constant19", value = 3 : i32} : <>, <i32>
    %108 = source {handshake.bb = 6 : ui32, handshake.name = "source11"} : <>
    %109 = constant %108 {handshake.bb = 6 : ui32, handshake.name = "constant20", value = 0 : i32} : <>, <i32>
    %110 = cmpi ne, %105, %109 {handshake.bb = 6 : ui32, handshake.name = "cmpi4"} : <i32>
    %111 = shli %99, %107 {handshake.bb = 6 : ui32, handshake.name = "shli4"} : <i32>
    %112 = xori %99, %111 {handshake.bb = 6 : ui32, handshake.name = "xori2"} : <i32>
    %113 = addi %112, %104 {handshake.bb = 6 : ui32, handshake.name = "addi11"} : <i32>
    %114 = addi %113, %98 {handshake.bb = 6 : ui32, handshake.name = "addi12"} : <i32>
    %115 = select %110[%114, %97] {handshake.bb = 6 : ui32, handshake.name = "select0"} : <i1>, <i32>
    %116 = br %115 {handshake.bb = 6 : ui32, handshake.name = "br20"} : <i32>
    %117 = br %100 {handshake.bb = 6 : ui32, handshake.name = "br21"} : <i32>
    %118 = br %101 {handshake.bb = 6 : ui32, handshake.name = "br22"} : <i32>
    %119 = br %102 {handshake.bb = 6 : ui32, handshake.name = "br23"} : <i32>
    %120 = br %103 {handshake.bb = 6 : ui32, handshake.name = "br24"} : <i32>
    %121 = br %104 {handshake.bb = 6 : ui32, handshake.name = "br25"} : <i32>
    %122 = br %result_66 {handshake.bb = 6 : ui32, handshake.name = "br26"} : <>
    %123 = mux %index_69 [%falseResult_19, %116] {handshake.bb = 7 : ui32, handshake.name = "mux24"} : <i1>, [<i32>, <i32>] to <i32>
    %124 = mux %index_69 [%falseResult_9, %117] {handshake.bb = 7 : ui32, handshake.name = "mux25"} : <i1>, [<i32>, <i32>] to <i32>
    %125 = mux %index_69 [%falseResult_11, %118] {handshake.bb = 7 : ui32, handshake.name = "mux26"} : <i1>, [<i32>, <i32>] to <i32>
    %126 = mux %index_69 [%falseResult_13, %119] {handshake.bb = 7 : ui32, handshake.name = "mux27"} : <i1>, [<i32>, <i32>] to <i32>
    %127 = mux %index_69 [%falseResult_15, %120] {handshake.bb = 7 : ui32, handshake.name = "mux28"} : <i1>, [<i32>, <i32>] to <i32>
    %128 = mux %index_69 [%falseResult_17, %121] {handshake.bb = 7 : ui32, handshake.name = "mux29"} : <i1>, [<i32>, <i32>] to <i32>
    %result_68, %index_69 = control_merge [%falseResult_21, %122]  {handshake.bb = 7 : ui32, handshake.name = "control_merge6"} : [<>, <>] to <>, <i1>
    %129 = source {handshake.bb = 7 : ui32, handshake.name = "source12"} : <>
    %130 = constant %129 {handshake.bb = 7 : ui32, handshake.name = "constant21", value = 1 : i32} : <>, <i32>
    %131 = addi %128, %130 {handshake.bb = 7 : ui32, handshake.name = "addi13"} : <i32>
    %132 = cmpi ne, %128, %127 {handshake.bb = 7 : ui32, handshake.name = "cmpi5"} : <i32>
    %trueResult_70, %falseResult_71 = cond_br %132, %131 {handshake.bb = 7 : ui32, handshake.name = "cond_br35"} : <i1>, <i32>
    %trueResult_72, %falseResult_73 = cond_br %132, %123 {handshake.bb = 7 : ui32, handshake.name = "cond_br36"} : <i1>, <i32>
    %trueResult_74, %falseResult_75 = cond_br %132, %124 {handshake.bb = 7 : ui32, handshake.name = "cond_br37"} : <i1>, <i32>
    %trueResult_76, %falseResult_77 = cond_br %132, %125 {handshake.bb = 7 : ui32, handshake.name = "cond_br38"} : <i1>, <i32>
    %trueResult_78, %falseResult_79 = cond_br %132, %126 {handshake.bb = 7 : ui32, handshake.name = "cond_br39"} : <i1>, <i32>
    %trueResult_80, %falseResult_81 = cond_br %132, %127 {handshake.bb = 7 : ui32, handshake.name = "cond_br40"} : <i1>, <i32>
    %trueResult_82, %falseResult_83 = cond_br %132, %result_68 {handshake.bb = 7 : ui32, handshake.name = "cond_br41"} : <i1>, <>
    %133 = mux %index_85 [%falseResult_5, %falseResult_73] {handshake.bb = 8 : ui32, handshake.name = "mux30"} : <i1>, [<i32>, <i32>] to <i32>
    %result_84, %index_85 = control_merge [%falseResult_3, %falseResult_83]  {handshake.bb = 8 : ui32, handshake.name = "control_merge7"} : [<>, <>] to <>, <i1>
    end {handshake.bb = 8 : ui32, handshake.name = "end0"} %133, %arg2 : <i32>, <>
  }
}

