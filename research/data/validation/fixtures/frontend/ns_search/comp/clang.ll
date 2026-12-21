; ModuleID = 'build/frontend/ns_search/comp/ns_search.c'
source_filename = "build/frontend/ns_search/comp/ns_search.c"



; Function Attrs:  nounwind  uwtable
define dso_local i32 @ns_search(i32 noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca i32, align 4
  %11 = alloca i32, align 4
  store i32 %0, ptr %5, align 4
  store ptr %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  store i32 0, ptr %8, align 4
  br label %12

12:                                               ; preds = %87, %3
  %13 = load i32, ptr %8, align 4
  %14 = icmp slt i32 %13, 5
  br i1 %14, label %15, label %90

15:                                               ; preds = %12
  store i32 0, ptr %9, align 4
  br label %16

16:                                               ; preds = %83, %15
  %17 = load i32, ptr %9, align 4
  %18 = icmp slt i32 %17, 5
  br i1 %18, label %19, label %86

19:                                               ; preds = %16
  store i32 0, ptr %10, align 4
  br label %20

20:                                               ; preds = %79, %19
  %21 = load i32, ptr %10, align 4
  %22 = icmp slt i32 %21, 5
  br i1 %22, label %23, label %82

23:                                               ; preds = %20
  store i32 0, ptr %11, align 4
  br label %24

24:                                               ; preds = %75, %23
  %25 = load i32, ptr %11, align 4
  %26 = icmp slt i32 %25, 5
  br i1 %26, label %27, label %78

27:                                               ; preds = %24
  %28 = load ptr, ptr %6, align 8
  %29 = load i32, ptr %8, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %28, i64 %30
  %32 = load i32, ptr %9, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %31, i64 0, i64 %33
  %35 = load i32, ptr %10, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds [5 x [5 x i32]], ptr %34, i64 0, i64 %36
  %38 = load i32, ptr %11, align 4
  %39 = sext i32 %38 to i64
  %40 = getelementptr inbounds [5 x i32], ptr %37, i64 0, i64 %39
  %41 = load i32, ptr %40, align 4
  %42 = load i32, ptr %5, align 4
  %43 = icmp eq i32 %41, %42
  br i1 %43, label %44, label %74

44:                                               ; preds = %27
  %45 = load ptr, ptr %7, align 8
  %46 = load i32, ptr %8, align 4
  %47 = sext i32 %46 to i64
  %48 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %45, i64 %47
  %49 = load i32, ptr %9, align 4
  %50 = sext i32 %49 to i64
  %51 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %48, i64 0, i64 %50
  %52 = load i32, ptr %10, align 4
  %53 = sext i32 %52 to i64
  %54 = getelementptr inbounds [5 x [5 x i32]], ptr %51, i64 0, i64 %53
  %55 = load i32, ptr %11, align 4
  %56 = sext i32 %55 to i64
  %57 = getelementptr inbounds [5 x i32], ptr %54, i64 0, i64 %56
  %58 = load i32, ptr %57, align 4
  %59 = load ptr, ptr %6, align 8
  %60 = load i32, ptr %8, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %59, i64 %61
  %63 = load i32, ptr %9, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %62, i64 0, i64 %64
  %66 = load i32, ptr %10, align 4
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds [5 x [5 x i32]], ptr %65, i64 0, i64 %67
  %69 = load i32, ptr %11, align 4
  %70 = sext i32 %69 to i64
  %71 = getelementptr inbounds [5 x i32], ptr %68, i64 0, i64 %70
  %72 = load i32, ptr %71, align 4
  %73 = add nsw i32 %58, %72
  store i32 %73, ptr %4, align 4
  br label %91

74:                                               ; preds = %27
  br label %75

75:                                               ; preds = %74
  %76 = load i32, ptr %11, align 4
  %77 = add nsw i32 %76, 1
  store i32 %77, ptr %11, align 4
  br label %24, !llvm.loop !6

78:                                               ; preds = %24
  br label %79

79:                                               ; preds = %78
  %80 = load i32, ptr %10, align 4
  %81 = add nsw i32 %80, 1
  store i32 %81, ptr %10, align 4
  br label %20, !llvm.loop !8

82:                                               ; preds = %20
  br label %83

83:                                               ; preds = %82
  %84 = load i32, ptr %9, align 4
  %85 = add nsw i32 %84, 1
  store i32 %85, ptr %9, align 4
  br label %16, !llvm.loop !9

86:                                               ; preds = %16
  br label %87

87:                                               ; preds = %86
  %88 = load i32, ptr %8, align 4
  %89 = add nsw i32 %88, 1
  store i32 %89, ptr %8, align 4
  br label %12, !llvm.loop !10

90:                                               ; preds = %12
  store i32 -1, ptr %4, align 4
  br label %91

91:                                               ; preds = %90, %44
  %92 = load i32, ptr %4, align 4
  ret i32 %92
}

; Function Attrs:  nounwind  uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [5 x [5 x [5 x [5 x i32]]]], align 16
  %3 = alloca [5 x [5 x [5 x [5 x i32]]]], align 16
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 400, ptr %4, align 4
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %81, %0
  %10 = load i32, ptr %5, align 4
  %11 = icmp slt i32 %10, 5
  br i1 %11, label %12, label %84

12:                                               ; preds = %9
  store i32 0, ptr %6, align 4
  br label %13

13:                                               ; preds = %77, %12
  %14 = load i32, ptr %6, align 4
  %15 = icmp slt i32 %14, 5
  br i1 %15, label %16, label %80

16:                                               ; preds = %13
  store i32 0, ptr %7, align 4
  br label %17

17:                                               ; preds = %73, %16
  %18 = load i32, ptr %7, align 4
  %19 = icmp slt i32 %18, 5
  br i1 %19, label %20, label %76

20:                                               ; preds = %17
  store i32 0, ptr %8, align 4
  br label %21

21:                                               ; preds = %69, %20
  %22 = load i32, ptr %8, align 4
  %23 = icmp slt i32 %22, 5
  br i1 %23, label %24, label %72

24:                                               ; preds = %21
  %25 = load i32, ptr %5, align 4
  %26 = load i32, ptr %5, align 4
  %27 = sext i32 %26 to i64
  %28 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %2, i64 0, i64 %27
  %29 = load i32, ptr %6, align 4
  %30 = sext i32 %29 to i64
  %31 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %28, i64 0, i64 %30
  %32 = load i32, ptr %7, align 4
  %33 = sext i32 %32 to i64
  %34 = getelementptr inbounds [5 x [5 x i32]], ptr %31, i64 0, i64 %33
  %35 = load i32, ptr %8, align 4
  %36 = sext i32 %35 to i64
  %37 = getelementptr inbounds [5 x i32], ptr %34, i64 0, i64 %36
  store i32 %25, ptr %37, align 4
  %38 = load i32, ptr %5, align 4
  %39 = icmp eq i32 %38, 2
  %40 = zext i1 %39 to i32
  %41 = icmp ne i32 %40, 0
  %42 = zext i1 %41 to i32
  %43 = load i32, ptr %8, align 4
  %44 = icmp eq i32 %43, 4
  %45 = zext i1 %44 to i32
  %46 = icmp ne i32 %45, 0
  %47 = zext i1 %46 to i32
  %48 = and i32 %42, %47
  %49 = icmp ne i32 %48, 0
  br i1 %49, label %50, label %51

50:                                               ; preds = %24
  br label %55

51:                                               ; preds = %24
  %52 = load i32, ptr %5, align 4
  %53 = mul nsw i32 111, %52
  %54 = add nsw i32 123, %53
  br label %55

55:                                               ; preds = %51, %50
  %56 = phi i32 [ 0, %50 ], [ %54, %51 ]
  %57 = load i32, ptr %5, align 4
  %58 = sext i32 %57 to i64
  %59 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %3, i64 0, i64 %58
  %60 = load i32, ptr %6, align 4
  %61 = sext i32 %60 to i64
  %62 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %59, i64 0, i64 %61
  %63 = load i32, ptr %7, align 4
  %64 = sext i32 %63 to i64
  %65 = getelementptr inbounds [5 x [5 x i32]], ptr %62, i64 0, i64 %64
  %66 = load i32, ptr %8, align 4
  %67 = sext i32 %66 to i64
  %68 = getelementptr inbounds [5 x i32], ptr %65, i64 0, i64 %67
  store i32 %56, ptr %68, align 4
  br label %69

69:                                               ; preds = %55
  %70 = load i32, ptr %8, align 4
  %71 = add nsw i32 %70, 1
  store i32 %71, ptr %8, align 4
  br label %21, !llvm.loop !11

72:                                               ; preds = %21
  br label %73

73:                                               ; preds = %72
  %74 = load i32, ptr %7, align 4
  %75 = add nsw i32 %74, 1
  store i32 %75, ptr %7, align 4
  br label %17, !llvm.loop !12

76:                                               ; preds = %17
  br label %77

77:                                               ; preds = %76
  %78 = load i32, ptr %6, align 4
  %79 = add nsw i32 %78, 1
  store i32 %79, ptr %6, align 4
  br label %13, !llvm.loop !13

80:                                               ; preds = %13
  br label %81

81:                                               ; preds = %80
  %82 = load i32, ptr %5, align 4
  %83 = add nsw i32 %82, 1
  store i32 %83, ptr %5, align 4
  br label %9, !llvm.loop !14

84:                                               ; preds = %9
  %85 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %2, i64 0, i64 4
  %86 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %85, i64 0, i64 4
  %87 = getelementptr inbounds [5 x [5 x i32]], ptr %86, i64 0, i64 4
  %88 = getelementptr inbounds [5 x i32], ptr %87, i64 0, i64 4
  store i32 401, ptr %88, align 16
  %89 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %3, i64 0, i64 4
  %90 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %89, i64 0, i64 4
  %91 = getelementptr inbounds [5 x [5 x i32]], ptr %90, i64 0, i64 4
  %92 = getelementptr inbounds [5 x i32], ptr %91, i64 0, i64 4
  store i32 1111, ptr %92, align 16
  %93 = load i32, ptr %4, align 4
  %94 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %2, i64 0, i64 0
  %95 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %3, i64 0, i64 0
  %96 = call i32 @ns_search(i32 noundef %93, ptr noundef %94, ptr noundef %95)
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
!11 = distinct !{!11, !7}
!12 = distinct !{!12, !7}
!13 = distinct !{!13, !7}
!14 = distinct !{!14, !7}
