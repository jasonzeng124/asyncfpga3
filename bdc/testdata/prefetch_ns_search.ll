; ModuleID = 'build/frontend/ns_search/comp/clang.ll'
source_filename = "build/frontend/ns_search/comp/ns_search.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @ns_search(i32 noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  br label %4

4:                                                ; preds = %3, %38
  %.0412 = phi i32 [ 0, %3 ], [ %39, %38 ]
  %5 = zext i32 %.0412 to i64
  br label %6

6:                                                ; preds = %4, %35
  %.0311 = phi i32 [ 0, %4 ], [ %36, %35 ]
  %7 = zext i32 %.0311 to i64
  br label %8

8:                                                ; preds = %6, %32
  %.0210 = phi i32 [ 0, %6 ], [ %33, %32 ]
  %9 = zext i32 %.0210 to i64
  br label %10

10:                                               ; preds = %8, %29
  %.019 = phi i32 [ 0, %8 ], [ %30, %29 ]
  %11 = zext i32 %.019 to i64
  %12 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %1, i64 %5, i64 %7, i64 %9, i64 %11
  %13 = load i32, ptr %12, align 4
  %14 = icmp eq i32 %13, %0
  br i1 %14, label %15, label %29

15:                                               ; preds = %10
  %.04.lcssa8 = phi i32 [ %.0412, %10 ]
  %.03.lcssa7 = phi i32 [ %.0311, %10 ]
  %.02.lcssa6 = phi i32 [ %.0210, %10 ]
  %.01.lcssa5 = phi i32 [ %.019, %10 ]
  %16 = zext i32 %.04.lcssa8 to i64
  %17 = zext i32 %.03.lcssa7 to i64
  %18 = zext i32 %.02.lcssa6 to i64
  %19 = zext i32 %.01.lcssa5 to i64
  %20 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %2, i64 %16, i64 %17, i64 %18, i64 %19
  %21 = load i32, ptr %20, align 4
  %22 = zext i32 %.04.lcssa8 to i64
  %23 = zext i32 %.03.lcssa7 to i64
  %24 = zext i32 %.02.lcssa6 to i64
  %25 = zext i32 %.01.lcssa5 to i64
  %26 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %1, i64 %22, i64 %23, i64 %24, i64 %25
  %27 = load i32, ptr %26, align 4
  %28 = add nsw i32 %21, %27
  br label %.loopexit

29:                                               ; preds = %10
  %30 = add nuw nsw i32 %.019, 1
  %31 = icmp ult i32 %30, 5
  br i1 %31, label %10, label %32, !llvm.loop !6

32:                                               ; preds = %29
  %33 = add nuw nsw i32 %.0210, 1
  %34 = icmp ult i32 %33, 5
  br i1 %34, label %8, label %35, !llvm.loop !8

35:                                               ; preds = %32
  %36 = add nuw nsw i32 %.0311, 1
  %37 = icmp ult i32 %36, 5
  br i1 %37, label %6, label %38, !llvm.loop !9

38:                                               ; preds = %35
  %39 = add nuw nsw i32 %.0412, 1
  %40 = icmp ult i32 %39, 5
  br i1 %40, label %4, label %.loopexit, !llvm.loop !10

.loopexit:                                        ; preds = %38, %15
  %.0 = phi i32 [ %28, %15 ], [ -1, %38 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [5 x [5 x [5 x [5 x i32]]]], align 16
  br label %2

2:                                                ; preds = %0, %19
  %.028 = phi i32 [ 0, %0 ], [ %20, %19 ]
  %3 = zext i32 %.028 to i64
  br label %4

4:                                                ; preds = %2, %16
  %.037 = phi i32 [ 0, %2 ], [ %17, %16 ]
  %5 = zext i32 %.037 to i64
  br label %6

6:                                                ; preds = %4, %13
  %.016 = phi i32 [ 0, %4 ], [ %14, %13 ]
  %7 = zext i32 %.016 to i64
  br label %8

8:                                                ; preds = %6, %8
  %.05 = phi i32 [ 0, %6 ], [ %11, %8 ]
  %9 = zext i32 %.05 to i64
  %10 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %1, i64 0, i64 %3, i64 %5, i64 %7, i64 %9
  store i32 %.028, ptr %10, align 4
  %11 = add nuw nsw i32 %.05, 1
  %12 = icmp ult i32 %11, 5
  br i1 %12, label %8, label %13, !llvm.loop !11

13:                                               ; preds = %8
  %14 = add nuw nsw i32 %.016, 1
  %15 = icmp ult i32 %14, 5
  br i1 %15, label %6, label %16, !llvm.loop !12

16:                                               ; preds = %13
  %17 = add nuw nsw i32 %.037, 1
  %18 = icmp ult i32 %17, 5
  br i1 %18, label %4, label %19, !llvm.loop !13

19:                                               ; preds = %16
  %20 = add nuw nsw i32 %.028, 1
  %21 = icmp ult i32 %20, 5
  br i1 %21, label %2, label %22, !llvm.loop !14

22:                                               ; preds = %19
  %23 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %1, i64 0, i64 4, i64 4, i64 4, i64 4
  store i32 401, ptr %23, align 16
  br label %24

24:                                               ; preds = %44, %22
  %.0412.i = phi i32 [ 0, %22 ], [ %45, %44 ]
  %25 = zext i32 %.0412.i to i64
  br label %26

26:                                               ; preds = %41, %24
  %.0311.i = phi i32 [ 0, %24 ], [ %42, %41 ]
  %27 = zext i32 %.0311.i to i64
  br label %28

28:                                               ; preds = %38, %26
  %.0210.i = phi i32 [ 0, %26 ], [ %39, %38 ]
  %29 = zext i32 %.0210.i to i64
  br label %30

30:                                               ; preds = %35, %28
  %.019.i = phi i32 [ 0, %28 ], [ %36, %35 ]
  %31 = zext i32 %.019.i to i64
  %32 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %1, i64 %25, i64 %27, i64 %29, i64 %31
  %33 = load i32, ptr %32, align 4
  %34 = icmp eq i32 %33, 400
  br i1 %34, label %ns_search.exit, label %35

35:                                               ; preds = %30
  %36 = add nuw nsw i32 %.019.i, 1
  %37 = icmp ult i32 %.019.i, 4
  br i1 %37, label %30, label %38, !llvm.loop !6

38:                                               ; preds = %35
  %39 = add nuw nsw i32 %.0210.i, 1
  %40 = icmp ult i32 %.0210.i, 4
  br i1 %40, label %28, label %41, !llvm.loop !8

41:                                               ; preds = %38
  %42 = add nuw nsw i32 %.0311.i, 1
  %43 = icmp ult i32 %.0311.i, 4
  br i1 %43, label %26, label %44, !llvm.loop !9

44:                                               ; preds = %41
  %45 = add nuw nsw i32 %.0412.i, 1
  %46 = icmp ult i32 %.0412.i, 4
  br i1 %46, label %24, label %ns_search.exit, !llvm.loop !10

ns_search.exit:                                   ; preds = %44, %30
  ret i32 0
}

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }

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
