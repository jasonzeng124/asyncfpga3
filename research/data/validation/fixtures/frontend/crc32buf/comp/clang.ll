; ModuleID = 'build/frontend/crc32buf/comp/crc32buf.c'
source_filename = "build/frontend/crc32buf/comp/crc32buf.c"



; Function Attrs:  nounwind  uwtable
define dso_local i32 @crc32buf(ptr noundef %0, i64 noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca i64, align 8
  %6 = alloca ptr, align 8
  %7 = alloca i64, align 8
  %8 = alloca i64, align 8
  store ptr %0, ptr %4, align 8
  store i64 %1, ptr %5, align 8
  store ptr %2, ptr %6, align 8
  store i64 0, ptr %8, align 8
  store i64 4294967295, ptr %7, align 8
  br label %9

9:                                                ; preds = %28, %3
  %10 = load i64, ptr %5, align 8
  %11 = icmp ne i64 %10, 0
  br i1 %11, label %12, label %33

12:                                               ; preds = %9
  %13 = load ptr, ptr %6, align 8
  %14 = load i64, ptr %7, align 8
  %15 = load ptr, ptr %4, align 8
  %16 = load i64, ptr %8, align 8
  %17 = getelementptr inbounds i8, ptr %15, i64 %16
  %18 = load i8, ptr %17, align 1
  %19 = zext i8 %18 to i64
  %20 = xor i64 %14, %19
  %21 = and i64 %20, 255
  %22 = getelementptr inbounds i32, ptr %13, i64 %21
  %23 = load i32, ptr %22, align 4
  %24 = zext i32 %23 to i64
  %25 = load i64, ptr %7, align 8
  %26 = lshr i64 %25, 8
  %27 = xor i64 %24, %26
  store i64 %27, ptr %7, align 8
  br label %28

28:                                               ; preds = %12
  %29 = load i64, ptr %5, align 8
  %30 = add i64 %29, -1
  store i64 %30, ptr %5, align 8
  %31 = load i64, ptr %8, align 8
  %32 = add i64 %31, 1
  store i64 %32, ptr %8, align 8
  br label %9, !llvm.loop !6

33:                                               ; preds = %9
  %34 = load i64, ptr %7, align 8
  %35 = xor i64 %34, -1
  %36 = load i64, ptr %7, align 8
  %37 = xor i64 %36, -1
  %38 = lshr i64 %37, 32
  %39 = xor i64 %35, %38
  %40 = trunc i64 %39 to i32
  ret i32 %40
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [256 x i32], align 16
  %3 = alloca [256 x i8], align 16
  %4 = alloca i64, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i64 43, ptr %4, align 8
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %41, %0
  %10 = load i32, ptr %5, align 4
  %11 = icmp slt i32 %10, 256
  br i1 %11, label %12, label %44

12:                                               ; preds = %9
  %13 = load i32, ptr %5, align 4
  store i32 %13, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %14

14:                                               ; preds = %33, %12
  %15 = load i32, ptr %7, align 4
  %16 = icmp slt i32 %15, 8
  br i1 %16, label %17, label %36

17:                                               ; preds = %14
  %18 = load i32, ptr %6, align 4
  %19 = and i32 %18, 1
  %20 = icmp ne i32 %19, 0
  br i1 %20, label %21, label %26

21:                                               ; preds = %17
  %22 = load i32, ptr %6, align 4
  %23 = lshr i32 %22, 1
  %24 = zext i32 %23 to i64
  %25 = xor i64 3988292384, %24
  br label %30

26:                                               ; preds = %17
  %27 = load i32, ptr %6, align 4
  %28 = lshr i32 %27, 1
  %29 = zext i32 %28 to i64
  br label %30

30:                                               ; preds = %26, %21
  %31 = phi i64 [ %25, %21 ], [ %29, %26 ]
  %32 = trunc i64 %31 to i32
  store i32 %32, ptr %6, align 4
  br label %33

33:                                               ; preds = %30
  %34 = load i32, ptr %7, align 4
  %35 = add nsw i32 %34, 1
  store i32 %35, ptr %7, align 4
  br label %14, !llvm.loop !8

36:                                               ; preds = %14
  %37 = load i32, ptr %6, align 4
  %38 = load i32, ptr %5, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds [256 x i32], ptr %2, i64 0, i64 %39
  store i32 %37, ptr %40, align 4
  br label %41

41:                                               ; preds = %36
  %42 = load i32, ptr %5, align 4
  %43 = add nsw i32 %42, 1
  store i32 %43, ptr %5, align 4
  br label %9, !llvm.loop !9

44:                                               ; preds = %9
  store i32 0, ptr %8, align 4
  br label %45

45:                                               ; preds = %56, %44
  %46 = load i32, ptr %8, align 4
  %47 = icmp slt i32 %46, 256
  br i1 %47, label %48, label %59

48:                                               ; preds = %45
  %49 = load i32, ptr %8, align 4
  %50 = mul nsw i32 %49, 7
  %51 = add nsw i32 %50, 1
  %52 = trunc i32 %51 to i8
  %53 = load i32, ptr %8, align 4
  %54 = sext i32 %53 to i64
  %55 = getelementptr inbounds [256 x i8], ptr %3, i64 0, i64 %54
  store i8 %52, ptr %55, align 1
  br label %56

56:                                               ; preds = %48
  %57 = load i32, ptr %8, align 4
  %58 = add nsw i32 %57, 1
  store i32 %58, ptr %8, align 4
  br label %45, !llvm.loop !10

59:                                               ; preds = %45
  %60 = getelementptr inbounds [256 x i8], ptr %3, i64 0, i64 0
  %61 = load i64, ptr %4, align 8
  %62 = getelementptr inbounds [256 x i32], ptr %2, i64 0, i64 0
  %63 = call i32 @crc32buf(ptr noundef %60, i64 noundef %61, ptr noundef %62)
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
