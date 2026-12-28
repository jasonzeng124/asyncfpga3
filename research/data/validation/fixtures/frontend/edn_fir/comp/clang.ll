; ModuleID = 'build/frontend/edn_fir/comp/edn_fir.c'
source_filename = "build/frontend/edn_fir/comp/edn_fir.c"



; Function Attrs:  nounwind  uwtable
define dso_local void @edn_fir(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  %9 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 0, ptr %7, align 8
  br label %10

10:                                               ; preds = %44, %3
  %11 = load i64, ptr %7, align 8
  %12 = icmp slt i64 %11, 50
  br i1 %12, label %13, label %47

13:                                               ; preds = %10
  store i64 0, ptr %9, align 8
  store i64 0, ptr %8, align 8
  br label %14

14:                                               ; preds = %34, %13
  %15 = load i64, ptr %8, align 8
  %16 = icmp slt i64 %15, 50
  br i1 %16, label %17, label %37

17:                                               ; preds = %14
  %18 = load ptr, ptr %4, align 8
  %19 = load i64, ptr %7, align 8
  %20 = load i64, ptr %8, align 8
  %21 = add nsw i64 %19, %20
  %22 = getelementptr inbounds i16, ptr %18, i64 %21
  %23 = load i16, ptr %22, align 2
  %24 = sext i16 %23 to i32
  %25 = load ptr, ptr %5, align 8
  %26 = load i64, ptr %8, align 8
  %27 = getelementptr inbounds i16, ptr %25, i64 %26
  %28 = load i16, ptr %27, align 2
  %29 = sext i16 %28 to i32
  %30 = mul nsw i32 %24, %29
  %31 = sext i32 %30 to i64
  %32 = load i64, ptr %9, align 8
  %33 = add nsw i64 %32, %31
  store i64 %33, ptr %9, align 8
  br label %34

34:                                               ; preds = %17
  %35 = load i64, ptr %8, align 8
  %36 = add nsw i64 %35, 1
  store i64 %36, ptr %8, align 8
  br label %14, !llvm.loop !6

37:                                               ; preds = %14
  %38 = load i64, ptr %9, align 8
  %39 = ashr i64 %38, 15
  %40 = trunc i64 %39 to i32
  %41 = load ptr, ptr %6, align 8
  %42 = load i64, ptr %7, align 8
  %43 = getelementptr inbounds i32, ptr %41, i64 %42
  store i32 %40, ptr %43, align 4
  br label %44

44:                                               ; preds = %37
  %45 = load i64, ptr %7, align 8
  %46 = add nsw i64 %45, 1
  store i64 %46, ptr %7, align 8
  br label %10, !llvm.loop !8

47:                                               ; preds = %10
  ret void
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [100 x i16], align 16
  %3 = alloca [50 x i16], align 16
  %4 = alloca [50 x i32], align 16
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %5, align 4
  br label %7

7:                                                ; preds = %18, %0
  %8 = load i32, ptr %5, align 4
  %9 = icmp slt i32 %8, 100
  br i1 %9, label %10, label %21

10:                                               ; preds = %7
  %11 = load i32, ptr %5, align 4
  %12 = mul nsw i32 37, %11
  %13 = sub nsw i32 %12, 1500
  %14 = trunc i32 %13 to i16
  %15 = load i32, ptr %5, align 4
  %16 = sext i32 %15 to i64
  %17 = getelementptr inbounds [100 x i16], ptr %2, i64 0, i64 %16
  store i16 %14, ptr %17, align 2
  br label %18

18:                                               ; preds = %10
  %19 = load i32, ptr %5, align 4
  %20 = add nsw i32 %19, 1
  store i32 %20, ptr %5, align 4
  br label %7, !llvm.loop !9

21:                                               ; preds = %7
  store i32 0, ptr %6, align 4
  br label %22

22:                                               ; preds = %33, %21
  %23 = load i32, ptr %6, align 4
  %24 = icmp slt i32 %23, 50
  br i1 %24, label %25, label %36

25:                                               ; preds = %22
  %26 = load i32, ptr %6, align 4
  %27 = mul nsw i32 129, %26
  %28 = sub nsw i32 3100, %27
  %29 = trunc i32 %28 to i16
  %30 = load i32, ptr %6, align 4
  %31 = sext i32 %30 to i64
  %32 = getelementptr inbounds [50 x i16], ptr %3, i64 0, i64 %31
  store i16 %29, ptr %32, align 2
  br label %33

33:                                               ; preds = %25
  %34 = load i32, ptr %6, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %6, align 4
  br label %22, !llvm.loop !10

36:                                               ; preds = %22
  %37 = getelementptr inbounds [100 x i16], ptr %2, i64 0, i64 0
  %38 = getelementptr inbounds [50 x i16], ptr %3, i64 0, i64 0
  %39 = getelementptr inbounds [50 x i32], ptr %4, i64 0, i64 0
  call void @edn_fir(ptr noundef %37, ptr noundef %38, ptr noundef %39)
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
!10 = distinct !{!10, !7}
