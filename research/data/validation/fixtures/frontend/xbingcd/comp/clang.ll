; ModuleID = 'build/frontend/xbingcd/comp/xbingcd.c'
source_filename = "build/frontend/xbingcd/comp/xbingcd.c"



; Function Attrs:  nounwind  uwtable
define dso_local i32 @xbingcd(i64 noundef %0, i64 noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  store i64 %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  store i64 1, ptr %7, align 8
  store i64 0, ptr %8, align 8
  %9 = load i64, ptr %3, align 8
  store i64 %9, ptr %5, align 8
  %10 = load i64, ptr %4, align 8
  store i64 %10, ptr %6, align 8
  br label %11

11:                                               ; preds = %38, %2
  %12 = load i64, ptr %3, align 8
  %13 = icmp ugt i64 %12, 0
  br i1 %13, label %14, label %39

14:                                               ; preds = %11
  %15 = load i64, ptr %3, align 8
  %16 = lshr i64 %15, 1
  store i64 %16, ptr %3, align 8
  %17 = load i64, ptr %7, align 8
  %18 = and i64 %17, 1
  %19 = icmp eq i64 %18, 0
  br i1 %19, label %20, label %25

20:                                               ; preds = %14
  %21 = load i64, ptr %7, align 8
  %22 = lshr i64 %21, 1
  store i64 %22, ptr %7, align 8
  %23 = load i64, ptr %8, align 8
  %24 = lshr i64 %23, 1
  store i64 %24, ptr %8, align 8
  br label %38

25:                                               ; preds = %14
  %26 = load i64, ptr %7, align 8
  %27 = load i64, ptr %6, align 8
  %28 = xor i64 %26, %27
  %29 = lshr i64 %28, 1
  %30 = load i64, ptr %7, align 8
  %31 = load i64, ptr %6, align 8
  %32 = and i64 %30, %31
  %33 = add i64 %29, %32
  store i64 %33, ptr %7, align 8
  %34 = load i64, ptr %8, align 8
  %35 = lshr i64 %34, 1
  %36 = load i64, ptr %5, align 8
  %37 = add i64 %35, %36
  store i64 %37, ptr %8, align 8
  br label %38

38:                                               ; preds = %25, %20
  br label %11, !llvm.loop !6

39:                                               ; preds = %11
  %40 = load i64, ptr %7, align 8
  %41 = load i64, ptr %8, align 8
  %42 = xor i64 %40, %41
  %43 = load i64, ptr %7, align 8
  %44 = load i64, ptr %8, align 8
  %45 = xor i64 %43, %44
  %46 = lshr i64 %45, 32
  %47 = xor i64 %42, %46
  %48 = trunc i64 %47 to i32
  ret i32 %48
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  store i64 -9223372036854775808, ptr %2, align 8
  store i64 -366962936819156833, ptr %3, align 8
  %4 = load i64, ptr %2, align 8
  %5 = load i64, ptr %3, align 8
  %6 = call i32 @xbingcd(i64 noundef %4, i64 noundef %5)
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
