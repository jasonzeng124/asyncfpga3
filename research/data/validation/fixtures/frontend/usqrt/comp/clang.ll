; ModuleID = 'build/frontend/usqrt/comp/usqrt.c'
source_filename = "build/frontend/usqrt/comp/usqrt.c"



; Function Attrs:  nounwind  uwtable
define dso_local i32 @usqrt(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i32, align 4
  store i64 %0, ptr %2, align 8
  store i64 0, ptr %3, align 8
  store i64 0, ptr %4, align 8
  store i64 0, ptr %5, align 8
  store i32 0, ptr %6, align 4
  br label %7

7:                                                ; preds = %34, %1
  %8 = load i32, ptr %6, align 4
  %9 = icmp slt i32 %8, 32
  br i1 %9, label %10, label %37

10:                                               ; preds = %7
  %11 = load i64, ptr %4, align 8
  %12 = shl i64 %11, 2
  %13 = load i64, ptr %2, align 8
  %14 = and i64 %13, 3221225472
  %15 = lshr i64 %14, 30
  %16 = add i64 %12, %15
  store i64 %16, ptr %4, align 8
  %17 = load i64, ptr %2, align 8
  %18 = shl i64 %17, 2
  store i64 %18, ptr %2, align 8
  %19 = load i64, ptr %3, align 8
  %20 = shl i64 %19, 1
  store i64 %20, ptr %3, align 8
  %21 = load i64, ptr %3, align 8
  %22 = shl i64 %21, 1
  %23 = add i64 %22, 1
  store i64 %23, ptr %5, align 8
  %24 = load i64, ptr %4, align 8
  %25 = load i64, ptr %5, align 8
  %26 = icmp uge i64 %24, %25
  br i1 %26, label %27, label %33

27:                                               ; preds = %10
  %28 = load i64, ptr %5, align 8
  %29 = load i64, ptr %4, align 8
  %30 = sub i64 %29, %28
  store i64 %30, ptr %4, align 8
  %31 = load i64, ptr %3, align 8
  %32 = add i64 %31, 1
  store i64 %32, ptr %3, align 8
  br label %33

33:                                               ; preds = %27, %10
  br label %34

34:                                               ; preds = %33
  %35 = load i32, ptr %6, align 4
  %36 = add nsw i32 %35, 1
  store i32 %36, ptr %6, align 4
  br label %7, !llvm.loop !6

37:                                               ; preds = %7
  %38 = load i64, ptr %3, align 8
  %39 = load i64, ptr %3, align 8
  %40 = lshr i64 %39, 32
  %41 = xor i64 %38, %40
  %42 = trunc i64 %41 to i32
  ret i32 %42
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  store i64 1072497001, ptr %2, align 8
  %3 = load i64, ptr %2, align 8
  %4 = call i32 @usqrt(i64 noundef %3)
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
