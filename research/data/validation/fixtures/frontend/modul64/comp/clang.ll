; ModuleID = 'build/frontend/modul64/comp/modul64.c'
source_filename = "build/frontend/modul64/comp/modul64.c"



; Function Attrs:  nounwind  uwtable
define dso_local i32 @modul64(i64 noundef %0, i64 noundef %1, i64 noundef %2) #0 {
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  store i64 %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store i64 %2, ptr %6, align 8
  store i64 1, ptr %7, align 8
  br label %9

9:                                                ; preds = %34, %3
  %10 = load i64, ptr %7, align 8
  %11 = icmp sle i64 %10, 64
  br i1 %11, label %12, label %37

12:                                               ; preds = %9
  %13 = load i64, ptr %4, align 8
  %14 = ashr i64 %13, 63
  store i64 %14, ptr %8, align 8
  %15 = load i64, ptr %4, align 8
  %16 = shl i64 %15, 1
  %17 = load i64, ptr %5, align 8
  %18 = lshr i64 %17, 63
  %19 = or i64 %16, %18
  store i64 %19, ptr %4, align 8
  %20 = load i64, ptr %5, align 8
  %21 = shl i64 %20, 1
  store i64 %21, ptr %5, align 8
  %22 = load i64, ptr %4, align 8
  %23 = load i64, ptr %8, align 8
  %24 = or i64 %22, %23
  %25 = load i64, ptr %6, align 8
  %26 = icmp uge i64 %24, %25
  br i1 %26, label %27, label %33

27:                                               ; preds = %12
  %28 = load i64, ptr %4, align 8
  %29 = load i64, ptr %6, align 8
  %30 = sub i64 %28, %29
  store i64 %30, ptr %4, align 8
  %31 = load i64, ptr %5, align 8
  %32 = add i64 %31, 1
  store i64 %32, ptr %5, align 8
  br label %33

33:                                               ; preds = %27, %12
  br label %34

34:                                               ; preds = %33
  %35 = load i64, ptr %7, align 8
  %36 = add nsw i64 %35, 1
  store i64 %36, ptr %7, align 8
  br label %9, !llvm.loop !6

37:                                               ; preds = %9
  %38 = load i64, ptr %4, align 8
  %39 = load i64, ptr %4, align 8
  %40 = lshr i64 %39, 32
  %41 = xor i64 %38, %40
  %42 = trunc i64 %41 to i32
  ret i32 %42
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  store i64 -366962936819156833, ptr %2, align 8
  store i64 380896260630216687, ptr %3, align 8
  store i64 0, ptr %4, align 8
  %5 = load i64, ptr %3, align 8
  %6 = load i64, ptr %4, align 8
  %7 = load i64, ptr %2, align 8
  %8 = call i32 @modul64(i64 noundef %5, i64 noundef %6, i64 noundef %7)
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
