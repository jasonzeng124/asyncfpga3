; ModuleID = 'build/frontend/expint/comp/expint.c'
source_filename = "build/frontend/expint/comp/expint.c"



; Function Attrs:  nounwind  uwtable
define dso_local i64 @foo(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = load i64, ptr %2, align 8
  %5 = mul nsw i64 %3, %4
  %6 = load i64, ptr %2, align 8
  %7 = mul nsw i64 8, %6
  %8 = add nsw i64 %5, %7
  %9 = load i64, ptr %2, align 8
  %10 = sub nsw i64 4, %9
  %11 = shl i64 %8, %10
  ret i64 %11
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @expint(i32 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i64, align 8
  %10 = alloca i64, align 8
  %11 = alloca i64, align 8
  %12 = alloca i64, align 8
  %13 = alloca i64, align 8
  %14 = alloca i64, align 8
  %15 = alloca i64, align 8
  %16 = alloca i64, align 8
  %17 = alloca i64, align 8
  store i32 %0, ptr %4, align 4
  store i64 %1, ptr %5, align 8
  %18 = load i32, ptr %4, align 4
  %19 = sub nsw i32 %18, 1
  store i32 %19, ptr %8, align 4
  %20 = load i64, ptr %5, align 8
  %21 = icmp sgt i64 %20, 1
  br i1 %21, label %22, label %78

22:                                               ; preds = %2
  %23 = load i64, ptr %5, align 8
  %24 = load i32, ptr %4, align 4
  %25 = sext i32 %24 to i64
  %26 = add nsw i64 %23, %25
  store i64 %26, ptr %10, align 8
  store i64 2000000, ptr %11, align 8
  store i64 30000000, ptr %12, align 8
  %27 = load i64, ptr %12, align 8
  store i64 %27, ptr %15, align 8
  store i32 1, ptr %6, align 4
  br label %28

28:                                               ; preds = %74, %22
  %29 = load i32, ptr %6, align 4
  %30 = icmp sle i32 %29, 100
  br i1 %30, label %31, label %77

31:                                               ; preds = %28
  %32 = load i32, ptr %6, align 4
  %33 = sub nsw i32 0, %32
  %34 = load i32, ptr %8, align 4
  %35 = load i32, ptr %6, align 4
  %36 = add nsw i32 %34, %35
  %37 = mul nsw i32 %33, %36
  %38 = sext i32 %37 to i64
  store i64 %38, ptr %9, align 8
  %39 = load i64, ptr %10, align 8
  %40 = add nsw i64 %39, 2
  store i64 %40, ptr %10, align 8
  %41 = load i64, ptr %9, align 8
  %42 = load i64, ptr %12, align 8
  %43 = mul nsw i64 %41, %42
  %44 = load i64, ptr %10, align 8
  %45 = add nsw i64 %43, %44
  %46 = mul nsw i64 10, %45
  store i64 %46, ptr %12, align 8
  %47 = load i64, ptr %10, align 8
  %48 = load i64, ptr %9, align 8
  %49 = trunc i64 %48 to i32
  %50 = load i64, ptr %11, align 8
  %51 = trunc i64 %50 to i32
  %52 = sdiv i32 %49, %51
  %53 = sext i32 %52 to i64
  %54 = add nsw i64 %47, %53
  store i64 %54, ptr %11, align 8
  %55 = load i64, ptr %11, align 8
  %56 = load i64, ptr %12, align 8
  %57 = mul nsw i64 %55, %56
  store i64 %57, ptr %13, align 8
  %58 = load i64, ptr %13, align 8
  %59 = load i64, ptr %15, align 8
  %60 = mul nsw i64 %59, %58
  store i64 %60, ptr %15, align 8
  %61 = load i64, ptr %13, align 8
  %62 = icmp slt i64 %61, 10000
  br i1 %62, label %63, label %73

63:                                               ; preds = %31
  %64 = load i64, ptr %15, align 8
  %65 = load i64, ptr %5, align 8
  %66 = sub nsw i64 0, %65
  %67 = mul nsw i64 %64, %66
  store i64 %67, ptr %17, align 8
  %68 = load i64, ptr %17, align 8
  %69 = load i64, ptr %17, align 8
  %70 = ashr i64 %69, 32
  %71 = xor i64 %68, %70
  %72 = trunc i64 %71 to i32
  store i32 %72, ptr %3, align 4
  br label %144

73:                                               ; preds = %31
  br label %74

74:                                               ; preds = %73
  %75 = load i32, ptr %6, align 4
  %76 = add nsw i32 %75, 1
  store i32 %76, ptr %6, align 4
  br label %28, !llvm.loop !6

77:                                               ; preds = %28
  br label %138

78:                                               ; preds = %2
  %79 = load i32, ptr %8, align 4
  %80 = icmp ne i32 %79, 0
  %81 = zext i1 %80 to i64
  %82 = select i1 %80, i32 2, i32 1000
  %83 = sext i32 %82 to i64
  store i64 %83, ptr %17, align 8
  store i64 1, ptr %14, align 8
  store i32 1, ptr %6, align 4
  br label %84

84:                                               ; preds = %134, %78
  %85 = load i32, ptr %6, align 4
  %86 = icmp sle i32 %85, 100
  br i1 %86, label %87, label %137

87:                                               ; preds = %84
  %88 = load i64, ptr %5, align 8
  %89 = sub nsw i64 0, %88
  %90 = trunc i64 %89 to i32
  %91 = load i32, ptr %6, align 4
  %92 = sdiv i32 %90, %91
  %93 = sext i32 %92 to i64
  %94 = load i64, ptr %14, align 8
  %95 = mul nsw i64 %94, %93
  store i64 %95, ptr %14, align 8
  %96 = load i32, ptr %6, align 4
  %97 = load i32, ptr %8, align 4
  %98 = icmp ne i32 %96, %97
  br i1 %98, label %99, label %108

99:                                               ; preds = %87
  %100 = load i64, ptr %14, align 8
  %101 = sub nsw i64 0, %100
  %102 = trunc i64 %101 to i32
  %103 = load i32, ptr %6, align 4
  %104 = load i32, ptr %8, align 4
  %105 = sub nsw i32 %103, %104
  %106 = sdiv i32 %102, %105
  %107 = sext i32 %106 to i64
  store i64 %107, ptr %13, align 8
  br label %130

108:                                              ; preds = %87
  store i64 255, ptr %16, align 8
  store i32 1, ptr %7, align 4
  br label %109

109:                                              ; preds = %120, %108
  %110 = load i32, ptr %7, align 4
  %111 = load i32, ptr %8, align 4
  %112 = icmp sle i32 %110, %111
  br i1 %112, label %113, label %123

113:                                              ; preds = %109
  %114 = load i32, ptr %7, align 4
  %115 = load i32, ptr %8, align 4
  %116 = add nsw i32 %114, %115
  %117 = sext i32 %116 to i64
  %118 = load i64, ptr %16, align 8
  %119 = add nsw i64 %118, %117
  store i64 %119, ptr %16, align 8
  br label %120

120:                                              ; preds = %113
  %121 = load i32, ptr %7, align 4
  %122 = add nsw i32 %121, 1
  store i32 %122, ptr %7, align 4
  br label %109, !llvm.loop !8

123:                                              ; preds = %109
  %124 = load i64, ptr %16, align 8
  %125 = load i64, ptr %14, align 8
  %126 = load i64, ptr %5, align 8
  %127 = call i64 @foo(i64 noundef %126)
  %128 = mul nsw i64 %125, %127
  %129 = add nsw i64 %124, %128
  store i64 %129, ptr %13, align 8
  br label %130

130:                                              ; preds = %123, %99
  %131 = load i64, ptr %13, align 8
  %132 = load i64, ptr %17, align 8
  %133 = add nsw i64 %132, %131
  store i64 %133, ptr %17, align 8
  br label %134

134:                                              ; preds = %130
  %135 = load i32, ptr %6, align 4
  %136 = add nsw i32 %135, 1
  store i32 %136, ptr %6, align 4
  br label %84, !llvm.loop !9

137:                                              ; preds = %84
  br label %138

138:                                              ; preds = %137, %77
  %139 = load i64, ptr %17, align 8
  %140 = load i64, ptr %17, align 8
  %141 = ashr i64 %140, 32
  %142 = xor i64 %139, %141
  %143 = trunc i64 %142 to i32
  store i32 %143, ptr %3, align 4
  br label %144

144:                                              ; preds = %138, %63
  %145 = load i32, ptr %3, align 4
  ret i32 %145
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  store i32 50, ptr %2, align 4
  store i64 1, ptr %3, align 8
  %4 = load i32, ptr %2, align 4
  %5 = load i64, ptr %3, align 8
  %6 = call i32 @expint(i32 noundef %4, i64 noundef %5)
  ret i32 0
}

attributes #0 = {  nounwind  uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 18.0.0 (git@github.com:EPFL-LAP/llvm-project.git b06546b8f001a888f346b38b9f3ae0da11efbff2)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
