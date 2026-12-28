module {
  func.func @gcd(%arg0: i32, %arg1: i32) -> i32 {
    %c0_i32 = arith.constant 0 : i32
    %c1_i32 = arith.constant 1 : i32
    %false = arith.constant false
    %true = arith.constant true
    %c-1_i32 = arith.constant -1 : i32
    %0 = arith.cmpi eq, %arg0, %c0_i32 : i32
    cf.cond_br %0, ^bb13(%arg1 : i32), ^bb1
  ^bb1:  // pred: ^bb0
    %1 = arith.cmpi eq, %arg1, %c0_i32 : i32
    cf.cond_br %1, ^bb13(%arg0 : i32), ^bb2
  ^bb2:  // pred: ^bb1
    %2 = arith.ori %arg0, %arg1 : i32
    %3 = arith.andi %2, %c1_i32 : i32
    %4 = arith.cmpi eq, %3, %c0_i32 : i32
    cf.cond_br %4, ^bb3(%arg0, %arg1, %c0_i32 : i32, i32, i32), ^bb4(%c0_i32, %arg1, %arg0 : i32, i32, i32)
  ^bb3(%5: i32, %6: i32, %7: i32):  // 2 preds: ^bb2, ^bb3
    %8 = arith.shrsi %5, %c1_i32 : i32
    %9 = arith.shrsi %6, %c1_i32 : i32
    %10 = arith.addi %7, %c1_i32 : i32
    %11 = arith.ori %8, %9 : i32
    %12 = arith.andi %11, %c1_i32 : i32
    %13 = arith.cmpi eq, %12, %c0_i32 : i32
    %14 = arith.shrsi %8, %c1_i32 : i32
    %15 = arith.shrsi %9, %c1_i32 : i32
    %16 = arith.addi %10, %c1_i32 : i32
    %17 = arith.ori %14, %15 : i32
    %18 = arith.andi %17, %c1_i32 : i32
    %19 = arith.cmpi eq, %18, %c0_i32 : i32
    %20 = arith.select %13, %14, %8 : i32
    %21 = arith.select %13, %15, %9 : i32
    %22 = arith.select %13, %16, %10 : i32
    %23 = arith.select %13, %19, %false : i1
    %24 = arith.shrsi %14, %c1_i32 : i32
    %25 = arith.shrsi %15, %c1_i32 : i32
    %26 = arith.addi %16, %c1_i32 : i32
    %27 = arith.ori %24, %25 : i32
    %28 = arith.andi %27, %c1_i32 : i32
    %29 = arith.cmpi eq, %28, %c0_i32 : i32
    %30 = arith.select %23, %24, %20 : i32
    %31 = arith.select %23, %25, %21 : i32
    %32 = arith.select %23, %26, %22 : i32
    %33 = arith.select %23, %29, %false : i1
    %34 = arith.shrsi %24, %c1_i32 : i32
    %35 = arith.shrsi %25, %c1_i32 : i32
    %36 = arith.addi %26, %c1_i32 : i32
    %37 = arith.ori %34, %35 : i32
    %38 = arith.andi %37, %c1_i32 : i32
    %39 = arith.cmpi eq, %38, %c0_i32 : i32
    %40 = arith.select %33, %34, %30 : i32
    %41 = arith.select %33, %35, %31 : i32
    %42 = arith.select %33, %36, %32 : i32
    %43 = arith.select %33, %39, %false : i1
    cf.cond_br %43, ^bb3(%40, %41, %42 : i32, i32, i32), ^bb4(%42, %41, %40 : i32, i32, i32)
  ^bb4(%44: i32, %45: i32, %46: i32):  // 2 preds: ^bb2, ^bb3
    cf.br ^bb5(%46 : i32)
  ^bb5(%47: i32):  // 2 preds: ^bb4, ^bb5
    %48 = arith.cmpi slt, %47, %c1_i32 : i32
    %49 = arith.andi %47, %c1_i32 : i32
    %50 = arith.cmpi ne, %49, %c0_i32 : i32
    %51 = arith.ori %50, %48 : i1
    %52 = arith.shrsi %47, %c1_i32 : i32
    %53 = arith.cmpi slt, %52, %c1_i32 : i32
    %54 = arith.andi %52, %c1_i32 : i32
    %55 = arith.cmpi ne, %54, %c0_i32 : i32
    %56 = arith.ori %55, %53 : i1
    %57 = arith.shrsi %52, %c1_i32 : i32
    %58 = arith.select %51, %47, %52 : i32
    %59 = arith.select %51, %52, %57 : i32
    %60 = arith.select %51, %true, %56 : i1
    %61 = arith.cmpi slt, %57, %c1_i32 : i32
    %62 = arith.andi %57, %c1_i32 : i32
    %63 = arith.cmpi ne, %62, %c0_i32 : i32
    %64 = arith.ori %63, %61 : i1
    %65 = arith.shrsi %57, %c1_i32 : i32
    %66 = arith.select %60, %58, %57 : i32
    %67 = arith.select %60, %59, %65 : i32
    %68 = arith.select %60, %true, %64 : i1
    %69 = arith.cmpi slt, %65, %c1_i32 : i32
    %70 = arith.andi %65, %c1_i32 : i32
    %71 = arith.cmpi ne, %70, %c0_i32 : i32
    %72 = arith.ori %71, %69 : i1
    %73 = arith.shrsi %65, %c1_i32 : i32
    %74 = arith.select %68, %66, %65 : i32
    %75 = arith.select %68, %67, %73 : i32
    %76 = arith.select %68, %true, %72 : i1
    cf.cond_br %76, ^bb6(%74 : i32), ^bb5(%75 : i32)
  ^bb6(%77: i32):  // pred: ^bb5
    cf.br ^bb7(%45 : i32)
  ^bb7(%78: i32):  // 2 preds: ^bb6, ^bb7
    %79 = arith.cmpi slt, %78, %c1_i32 : i32
    %80 = arith.andi %78, %c1_i32 : i32
    %81 = arith.cmpi ne, %80, %c0_i32 : i32
    %82 = arith.ori %81, %79 : i1
    %83 = arith.shrsi %78, %c1_i32 : i32
    %84 = arith.cmpi slt, %83, %c1_i32 : i32
    %85 = arith.andi %83, %c1_i32 : i32
    %86 = arith.cmpi ne, %85, %c0_i32 : i32
    %87 = arith.ori %86, %84 : i1
    %88 = arith.shrsi %83, %c1_i32 : i32
    %89 = arith.select %82, %78, %83 : i32
    %90 = arith.select %82, %83, %88 : i32
    %91 = arith.select %82, %true, %87 : i1
    %92 = arith.cmpi slt, %88, %c1_i32 : i32
    %93 = arith.andi %88, %c1_i32 : i32
    %94 = arith.cmpi ne, %93, %c0_i32 : i32
    %95 = arith.ori %94, %92 : i1
    %96 = arith.shrsi %88, %c1_i32 : i32
    %97 = arith.select %91, %89, %88 : i32
    %98 = arith.select %91, %90, %96 : i32
    %99 = arith.select %91, %true, %95 : i1
    %100 = arith.cmpi slt, %96, %c1_i32 : i32
    %101 = arith.andi %96, %c1_i32 : i32
    %102 = arith.cmpi ne, %101, %c0_i32 : i32
    %103 = arith.ori %102, %100 : i1
    %104 = arith.shrsi %96, %c1_i32 : i32
    %105 = arith.select %99, %97, %96 : i32
    %106 = arith.select %99, %98, %104 : i32
    %107 = arith.select %99, %true, %103 : i1
    cf.cond_br %107, ^bb8(%105 : i32), ^bb7(%106 : i32)
  ^bb8(%108: i32):  // pred: ^bb7
    %109 = arith.cmpi eq, %77, %c0_i32 : i32
    cf.cond_br %109, ^bb12(%108 : i32), ^bb10(%77, %108 : i32, i32)
  ^bb9(%110: i32):  // pred: ^bb11
    %111 = arith.cmpi slt, %114, %115 : i32
    %112 = arith.select %111, %114, %115 : i32
    %113 = arith.cmpi eq, %110, %c0_i32 : i32
    cf.cond_br %113, ^bb12(%112 : i32), ^bb10(%110, %112 : i32, i32)
  ^bb10(%114: i32, %115: i32):  // 2 preds: ^bb8, ^bb9
    %116 = arith.subi %114, %115 : i32
    %117 = arith.cmpi sgt, %116, %c-1_i32 : i32
    %118 = arith.subi %c0_i32, %116 : i32
    %119 = arith.select %117, %116, %118 : i32
    cf.br ^bb11(%119 : i32)
  ^bb11(%120: i32):  // 2 preds: ^bb10, ^bb11
    %121 = arith.cmpi slt, %120, %c1_i32 : i32
    %122 = arith.andi %120, %c1_i32 : i32
    %123 = arith.cmpi ne, %122, %c0_i32 : i32
    %124 = arith.ori %123, %121 : i1
    %125 = arith.shrsi %120, %c1_i32 : i32
    %126 = arith.cmpi slt, %125, %c1_i32 : i32
    %127 = arith.andi %125, %c1_i32 : i32
    %128 = arith.cmpi ne, %127, %c0_i32 : i32
    %129 = arith.ori %128, %126 : i1
    %130 = arith.shrsi %125, %c1_i32 : i32
    %131 = arith.select %124, %120, %125 : i32
    %132 = arith.select %124, %125, %130 : i32
    %133 = arith.select %124, %true, %129 : i1
    %134 = arith.cmpi slt, %130, %c1_i32 : i32
    %135 = arith.andi %130, %c1_i32 : i32
    %136 = arith.cmpi ne, %135, %c0_i32 : i32
    %137 = arith.ori %136, %134 : i1
    %138 = arith.shrsi %130, %c1_i32 : i32
    %139 = arith.select %133, %131, %130 : i32
    %140 = arith.select %133, %132, %138 : i32
    %141 = arith.select %133, %true, %137 : i1
    %142 = arith.cmpi slt, %138, %c1_i32 : i32
    %143 = arith.andi %138, %c1_i32 : i32
    %144 = arith.cmpi ne, %143, %c0_i32 : i32
    %145 = arith.ori %144, %142 : i1
    %146 = arith.shrsi %138, %c1_i32 : i32
    %147 = arith.select %141, %139, %138 : i32
    %148 = arith.select %141, %140, %146 : i32
    %149 = arith.select %141, %true, %145 : i1
    cf.cond_br %149, ^bb9(%147 : i32), ^bb11(%148 : i32)
  ^bb12(%150: i32):  // 2 preds: ^bb8, ^bb9
    %151 = arith.shli %150, %44 : i32
    cf.br ^bb13(%151 : i32)
  ^bb13(%152: i32):  // 3 preds: ^bb0, ^bb1, ^bb12
    return %152 : i32
  }
}
