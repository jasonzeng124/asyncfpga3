module {
  func.func @gcd(%arg0: i32 {handshake.arg_name = "a"}, %arg1: i32 {handshake.arg_name = "b"}) -> i32 {
    %c0_i32 = arith.constant {handshake.name = "constant0"} 0 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 {handshake.name = "cmpi0"} : i32
    cf.cond_br %0, ^bb13(%arg1 : i32), ^bb1 {handshake.name = "cond_br0"}
  ^bb1:  // pred: ^bb0
    %c0_i32_0 = arith.constant {handshake.name = "constant7"} 0 : i32
    %1 = arith.cmpi eq, %arg1, %c0_i32_0 {handshake.name = "cmpi1"} : i32
    cf.cond_br %1, ^bb13(%arg0 : i32), ^bb2 {handshake.name = "cond_br1"}
  ^bb2:  // pred: ^bb1
    %c1_i32 = arith.constant {handshake.name = "constant8"} 1 : i32
    %c0_i32_1 = arith.constant {handshake.name = "constant9"} 0 : i32
    %2 = arith.ori %arg0, %arg1 {handshake.name = "ori0"} : i32
    %3 = arith.andi %2, %c1_i32 {handshake.name = "andi0"} : i32
    %4 = arith.cmpi eq, %3, %c0_i32_1 {handshake.name = "cmpi2"} : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32_1 : i32, i32, i32), ^bb4(%c0_i32_1, %arg1, %arg0 : i32, i32, i32) {handshake.name = "cond_br2"}
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb3
    %c1_i32_2 = arith.constant {handshake.name = "constant10"} 1 : i32
    %c0_i32_3 = arith.constant {handshake.name = "constant11"} 0 : i32
    %c2_i32 = arith.constant {handshake.name = "constant12"} 2 : i32
    %c3_i32 = arith.constant {handshake.name = "constant13"} 3 : i32
    %c4_i32 = arith.constant {handshake.name = "constant14"} 4 : i32
    %8 = arith.shrsi %5, %c1_i32_2 {handshake.name = "shrsi0"} : i32
    %9 = arith.shrsi %6, %c1_i32_2 {handshake.name = "shrsi1"} : i32
    %10 = arith.addi %7, %c1_i32_2 {handshake.name = "addi0"} : i32
    %11 = arith.ori %8, %9 {handshake.name = "ori1"} : i32
    %12 = arith.andi %11, %c1_i32_2 {handshake.name = "andi1"} : i32
    %13 = arith.cmpi eq, %12, %c0_i32_3 {handshake.name = "cmpi3"} : i32
    %14 = arith.shrsi %8, %c1_i32_2 {handshake.name = "shrsi2"} : i32
    %15 = arith.shrsi %9, %c1_i32_2 {handshake.name = "shrsi3"} : i32
    %16 = arith.addi %7, %c2_i32 {handshake.name = "addi1"} : i32
    %17 = arith.ori %14, %15 {handshake.name = "ori2"} : i32
    %18 = arith.andi %17, %c1_i32_2 {handshake.name = "andi2"} : i32
    %19 = arith.cmpi eq, %18, %c0_i32_3 {handshake.name = "cmpi4"} : i32
    %20 = arith.select %13, %14, %8 {handshake.name = "select0"} : i32
    %21 = arith.select %13, %15, %9 {handshake.name = "select1"} : i32
    %22 = arith.select %13, %16, %10 {handshake.name = "select2"} : i32
    %23 = arith.andi %13, %19 {handshake.name = "andi17"} : i1
    %24 = arith.shrsi %14, %c1_i32_2 {handshake.name = "shrsi4"} : i32
    %25 = arith.shrsi %15, %c1_i32_2 {handshake.name = "shrsi5"} : i32
    %26 = arith.addi %7, %c3_i32 {handshake.name = "addi2"} : i32
    %27 = arith.ori %24, %25 {handshake.name = "ori3"} : i32
    %28 = arith.andi %27, %c1_i32_2 {handshake.name = "andi3"} : i32
    %29 = arith.cmpi eq, %28, %c0_i32_3 {handshake.name = "cmpi5"} : i32
    %30 = arith.select %23, %24, %20 {handshake.name = "select4"} : i32
    %31 = arith.select %23, %25, %21 {handshake.name = "select5"} : i32
    %32 = arith.select %23, %26, %22 {handshake.name = "select6"} : i32
    %33 = arith.andi %23, %29 {handshake.name = "andi18"} : i1
    %34 = arith.shrsi %24, %c1_i32_2 {handshake.name = "shrsi6"} : i32
    %35 = arith.shrsi %25, %c1_i32_2 {handshake.name = "shrsi7"} : i32
    %36 = arith.addi %7, %c4_i32 {handshake.name = "addi3"} : i32
    %37 = arith.ori %34, %35 {handshake.name = "ori4"} : i32
    %38 = arith.andi %37, %c1_i32_2 {handshake.name = "andi4"} : i32
    %39 = arith.cmpi eq, %38, %c0_i32_3 {handshake.name = "cmpi6"} : i32
    %40 = arith.select %33, %34, %30 {handshake.name = "select8"} : i32
    %41 = arith.select %33, %35, %31 {handshake.name = "select9"} : i32
    %42 = arith.select %33, %36, %32 {handshake.name = "select10"} : i32
    %43 = arith.andi %33, %39 {handshake.name = "andi19"} : i1
    cf.cond_br %43, ^bb3(%40, %41, %42 : i32, i32, i32), ^bb4(%42, %41, %40 : i32, i32, i32) {handshake.name = "cond_br3"}
  ^bb4(%44: i32, %45: i32, %46: i32):  // 2 preds: ^bb2, ^bb3
    cf.br ^bb5(%46 : i32) {handshake.name = "br0"}
  ^bb5(%47: i32):  // 2 preds: ^bb4, ^bb5
    %true = arith.constant {handshake.name = "constant15"} true
    %c1_i32_4 = arith.constant {handshake.name = "constant16"} 1 : i32
    %c0_i32_5 = arith.constant {handshake.name = "constant17"} 0 : i32
    %48 = arith.cmpi slt, %47, %c1_i32_4 {handshake.name = "cmpi7"} : i32
    %49 = arith.andi %47, %c1_i32_4 {handshake.name = "andi5"} : i32
    %50 = arith.cmpi ne, %49, %c0_i32_5 {handshake.name = "cmpi8"} : i32
    %51 = arith.ori %50, %48 {handshake.name = "ori5"} : i1
    %52 = arith.shrsi %47, %c1_i32_4 {handshake.name = "shrsi8"} : i32
    %53 = arith.cmpi slt, %52, %c1_i32_4 {handshake.name = "cmpi9"} : i32
    %54 = arith.andi %52, %c1_i32_4 {handshake.name = "andi6"} : i32
    %55 = arith.cmpi ne, %54, %c0_i32_5 {handshake.name = "cmpi10"} : i32
    %56 = arith.ori %55, %53 {handshake.name = "ori6"} : i1
    %57 = arith.shrsi %52, %c1_i32_4 {handshake.name = "shrsi9"} : i32
    %58 = arith.select %51, %47, %52 {handshake.name = "select12"} : i32
    %59 = arith.select %51, %52, %57 {handshake.name = "select13"} : i32
    %60 = arith.xori %51, %true {handshake.name = "xori0"} : i1
    %61 = arith.andi %60, %56 {handshake.name = "andi20"} : i1
    %62 = arith.ori %51, %61 {handshake.name = "ori17"} : i1
    %63 = arith.cmpi slt, %57, %c1_i32_4 {handshake.name = "cmpi11"} : i32
    %64 = arith.andi %57, %c1_i32_4 {handshake.name = "andi7"} : i32
    %65 = arith.cmpi ne, %64, %c0_i32_5 {handshake.name = "cmpi12"} : i32
    %66 = arith.ori %65, %63 {handshake.name = "ori7"} : i1
    %67 = arith.shrsi %57, %c1_i32_4 {handshake.name = "shrsi10"} : i32
    %68 = arith.select %62, %58, %57 {handshake.name = "select15"} : i32
    %69 = arith.select %62, %59, %67 {handshake.name = "select16"} : i32
    %70 = arith.xori %62, %true {handshake.name = "xori1"} : i1
    %71 = arith.andi %70, %66 {handshake.name = "andi21"} : i1
    %72 = arith.ori %62, %71 {handshake.name = "ori18"} : i1
    %73 = arith.cmpi slt, %67, %c1_i32_4 {handshake.name = "cmpi13"} : i32
    %74 = arith.andi %67, %c1_i32_4 {handshake.name = "andi8"} : i32
    %75 = arith.cmpi ne, %74, %c0_i32_5 {handshake.name = "cmpi14"} : i32
    %76 = arith.ori %75, %73 {handshake.name = "ori8"} : i1
    %77 = arith.shrsi %67, %c1_i32_4 {handshake.name = "shrsi11"} : i32
    %78 = arith.select %72, %68, %67 {handshake.name = "select18"} : i32
    %79 = arith.select %72, %69, %77 {handshake.name = "select19"} : i32
    %80 = arith.xori %72, %true {handshake.name = "xori2"} : i1
    %81 = arith.andi %80, %76 {handshake.name = "andi22"} : i1
    %82 = arith.ori %72, %81 {handshake.name = "ori19"} : i1
    cf.cond_br %82, ^bb6(%78 : i32), ^bb5(%79 : i32) {handshake.name = "cond_br4"}
  ^bb6(%83: i32):  // pred: ^bb5
    cf.br ^bb7(%45 : i32) {handshake.name = "br1"}
  ^bb7(%84: i32):  // 2 preds: ^bb6, ^bb7
    %true_6 = arith.constant {handshake.name = "constant18"} true
    %c1_i32_7 = arith.constant {handshake.name = "constant19"} 1 : i32
    %c0_i32_8 = arith.constant {handshake.name = "constant20"} 0 : i32
    %85 = arith.cmpi slt, %84, %c1_i32_7 {handshake.name = "cmpi15"} : i32
    %86 = arith.andi %84, %c1_i32_7 {handshake.name = "andi9"} : i32
    %87 = arith.cmpi ne, %86, %c0_i32_8 {handshake.name = "cmpi16"} : i32
    %88 = arith.ori %87, %85 {handshake.name = "ori9"} : i1
    %89 = arith.shrsi %84, %c1_i32_7 {handshake.name = "shrsi12"} : i32
    %90 = arith.cmpi slt, %89, %c1_i32_7 {handshake.name = "cmpi17"} : i32
    %91 = arith.andi %89, %c1_i32_7 {handshake.name = "andi10"} : i32
    %92 = arith.cmpi ne, %91, %c0_i32_8 {handshake.name = "cmpi18"} : i32
    %93 = arith.ori %92, %90 {handshake.name = "ori10"} : i1
    %94 = arith.shrsi %89, %c1_i32_7 {handshake.name = "shrsi13"} : i32
    %95 = arith.select %88, %84, %89 {handshake.name = "select21"} : i32
    %96 = arith.select %88, %89, %94 {handshake.name = "select22"} : i32
    %97 = arith.xori %88, %true_6 {handshake.name = "xori3"} : i1
    %98 = arith.andi %97, %93 {handshake.name = "andi23"} : i1
    %99 = arith.ori %88, %98 {handshake.name = "ori20"} : i1
    %100 = arith.cmpi slt, %94, %c1_i32_7 {handshake.name = "cmpi19"} : i32
    %101 = arith.andi %94, %c1_i32_7 {handshake.name = "andi11"} : i32
    %102 = arith.cmpi ne, %101, %c0_i32_8 {handshake.name = "cmpi20"} : i32
    %103 = arith.ori %102, %100 {handshake.name = "ori11"} : i1
    %104 = arith.shrsi %94, %c1_i32_7 {handshake.name = "shrsi14"} : i32
    %105 = arith.select %99, %95, %94 {handshake.name = "select24"} : i32
    %106 = arith.select %99, %96, %104 {handshake.name = "select25"} : i32
    %107 = arith.xori %99, %true_6 {handshake.name = "xori4"} : i1
    %108 = arith.andi %107, %103 {handshake.name = "andi24"} : i1
    %109 = arith.ori %99, %108 {handshake.name = "ori21"} : i1
    %110 = arith.cmpi slt, %104, %c1_i32_7 {handshake.name = "cmpi21"} : i32
    %111 = arith.andi %104, %c1_i32_7 {handshake.name = "andi12"} : i32
    %112 = arith.cmpi ne, %111, %c0_i32_8 {handshake.name = "cmpi22"} : i32
    %113 = arith.ori %112, %110 {handshake.name = "ori12"} : i1
    %114 = arith.shrsi %104, %c1_i32_7 {handshake.name = "shrsi15"} : i32
    %115 = arith.select %109, %105, %104 {handshake.name = "select27"} : i32
    %116 = arith.select %109, %106, %114 {handshake.name = "select28"} : i32
    %117 = arith.xori %109, %true_6 {handshake.name = "xori5"} : i1
    %118 = arith.andi %117, %113 {handshake.name = "andi25"} : i1
    %119 = arith.ori %109, %118 {handshake.name = "ori22"} : i1
    cf.cond_br %119, ^bb8(%115 : i32), ^bb7(%116 : i32) {handshake.name = "cond_br5"}
  ^bb8(%120: i32):  // pred: ^bb7
    %c0_i32_9 = arith.constant {handshake.name = "constant21"} 0 : i32
    %121 = arith.cmpi eq, %83, %c0_i32_9 {handshake.name = "cmpi23"} : i32
    cf.cond_br %121, ^bb12(%120 : i32), ^bb10(%83, %120 : i32, i32) {handshake.name = "cond_br6"}
  ^bb9(%122: i32):  // pred: ^bb11
    %c0_i32_10 = arith.constant {handshake.name = "constant22"} 0 : i32
    %123 = arith.cmpi slt, %126, %127 {handshake.name = "cmpi24"} : i32
    %124 = arith.select %123, %126, %127 {handshake.name = "select30"} : i32
    %125 = arith.cmpi eq, %122, %c0_i32_10 {handshake.name = "cmpi25"} : i32
    cf.cond_br %125, ^bb12(%124 : i32), ^bb10(%122, %124 : i32, i32) {handshake.name = "cond_br7"}
  ^bb10(%126: i32, %127: i32):  // 2 preds: ^bb8, ^bb9
    %c-1_i32 = arith.constant {handshake.name = "constant23"} -1 : i32
    %c0_i32_11 = arith.constant {handshake.name = "constant24"} 0 : i32
    %128 = arith.subi %126, %127 {handshake.name = "subi0"} : i32
    %129 = arith.cmpi sgt, %128, %c-1_i32 {handshake.name = "cmpi26"} : i32
    %130 = arith.subi %c0_i32_11, %128 {handshake.name = "subi1"} : i32
    %131 = arith.select %129, %128, %130 {handshake.name = "select31"} : i32
    cf.br ^bb11(%131 : i32) {handshake.name = "br2"}
  ^bb11(%132: i32):  // 2 preds: ^bb10, ^bb11
    %true_12 = arith.constant {handshake.name = "constant25"} true
    %c1_i32_13 = arith.constant {handshake.name = "constant26"} 1 : i32
    %c0_i32_14 = arith.constant {handshake.name = "constant27"} 0 : i32
    %133 = arith.cmpi slt, %132, %c1_i32_13 {handshake.name = "cmpi27"} : i32
    %134 = arith.andi %132, %c1_i32_13 {handshake.name = "andi13"} : i32
    %135 = arith.cmpi ne, %134, %c0_i32_14 {handshake.name = "cmpi28"} : i32
    %136 = arith.ori %135, %133 {handshake.name = "ori13"} : i1
    %137 = arith.shrsi %132, %c1_i32_13 {handshake.name = "shrsi16"} : i32
    %138 = arith.cmpi slt, %137, %c1_i32_13 {handshake.name = "cmpi29"} : i32
    %139 = arith.andi %137, %c1_i32_13 {handshake.name = "andi14"} : i32
    %140 = arith.cmpi ne, %139, %c0_i32_14 {handshake.name = "cmpi30"} : i32
    %141 = arith.ori %140, %138 {handshake.name = "ori14"} : i1
    %142 = arith.shrsi %137, %c1_i32_13 {handshake.name = "shrsi17"} : i32
    %143 = arith.select %136, %132, %137 {handshake.name = "select32"} : i32
    %144 = arith.select %136, %137, %142 {handshake.name = "select33"} : i32
    %145 = arith.xori %136, %true_12 {handshake.name = "xori6"} : i1
    %146 = arith.andi %145, %141 {handshake.name = "andi26"} : i1
    %147 = arith.ori %136, %146 {handshake.name = "ori23"} : i1
    %148 = arith.cmpi slt, %142, %c1_i32_13 {handshake.name = "cmpi31"} : i32
    %149 = arith.andi %142, %c1_i32_13 {handshake.name = "andi15"} : i32
    %150 = arith.cmpi ne, %149, %c0_i32_14 {handshake.name = "cmpi32"} : i32
    %151 = arith.ori %150, %148 {handshake.name = "ori15"} : i1
    %152 = arith.shrsi %142, %c1_i32_13 {handshake.name = "shrsi18"} : i32
    %153 = arith.select %147, %143, %142 {handshake.name = "select35"} : i32
    %154 = arith.select %147, %144, %152 {handshake.name = "select36"} : i32
    %155 = arith.xori %147, %true_12 {handshake.name = "xori7"} : i1
    %156 = arith.andi %155, %151 {handshake.name = "andi27"} : i1
    %157 = arith.ori %147, %156 {handshake.name = "ori24"} : i1
    %158 = arith.cmpi slt, %152, %c1_i32_13 {handshake.name = "cmpi33"} : i32
    %159 = arith.andi %152, %c1_i32_13 {handshake.name = "andi16"} : i32
    %160 = arith.cmpi ne, %159, %c0_i32_14 {handshake.name = "cmpi34"} : i32
    %161 = arith.ori %160, %158 {handshake.name = "ori16"} : i1
    %162 = arith.shrsi %152, %c1_i32_13 {handshake.name = "shrsi19"} : i32
    %163 = arith.select %157, %153, %152 {handshake.name = "select38"} : i32
    %164 = arith.select %157, %154, %162 {handshake.name = "select39"} : i32
    %165 = arith.xori %157, %true_12 {handshake.name = "xori8"} : i1
    %166 = arith.andi %165, %161 {handshake.name = "andi28"} : i1
    %167 = arith.ori %157, %166 {handshake.name = "ori25"} : i1
    cf.cond_br %167, ^bb9(%163 : i32), ^bb11(%164 : i32) {handshake.name = "cond_br8"}
  ^bb12(%168: i32):  // 2 preds: ^bb8, ^bb9
    %169 = arith.shli %168, %44 {handshake.name = "shli0"} : i32
    cf.br ^bb13(%169 : i32) {handshake.name = "br3"}
  ^bb13(%170: i32):  // 3 preds: ^bb0, ^bb1, ^bb12
    return {handshake.name = "return0"} %170 : i32
  }
}

