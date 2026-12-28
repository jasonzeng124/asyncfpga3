; ModuleID = 'build/frontend/matrix/comp/clang.opt.ll'
source_filename = "build/frontend/matrix/comp/matrix.c"

; Function Attrs: nounwind uwtable
define dso_local void @matrix(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  br label %4

4:                                                ; preds = %33, %3
  %.037 = phi i32 [ 0, %3 ], [ %34, %33 ]
  %5 = zext i32 %.037 to i64
  %6 = zext i32 %.037 to i64
  br label %7

7:                                                ; preds = %29, %4
  %.026 = phi i32 [ 0, %4 ], [ %32, %29 ]
  %8 = zext i32 %.026 to i64
  br label %9

9:                                                ; preds = %9, %7
  %.05 = phi i32 [ 0, %7 ], [ %27, %9 ]
  %.014 = phi i32 [ 0, %7 ], [ %26, %9 ]
  %10 = zext i32 %.05 to i64
  %11 = getelementptr inbounds [30 x i32], ptr %0, i64 %5, i64 %10
  %12 = load i32, ptr %11, align 4, !handshake.name !6
  %13 = zext i32 %.05 to i64
  %14 = getelementptr inbounds [30 x i32], ptr %1, i64 %13, i64 %8
  %15 = load i32, ptr %14, align 4, !handshake.name !7
  %16 = mul nsw i32 %12, %15
  %17 = add nsw i32 %.014, %16
  %18 = add nuw nsw i32 %.05, 1
  %19 = zext i32 %18 to i64
  %20 = getelementptr inbounds [30 x i32], ptr %0, i64 %5, i64 %19
  %21 = load i32, ptr %20, align 4, !handshake.name !8
  %22 = zext i32 %18 to i64
  %23 = getelementptr inbounds [30 x i32], ptr %1, i64 %22, i64 %8
  %24 = load i32, ptr %23, align 4, !handshake.name !9
  %25 = mul nsw i32 %21, %24
  %26 = add nsw i32 %17, %25
  %27 = add nuw nsw i32 %.05, 2
  %28 = icmp ult i32 %27, 30
  br i1 %28, label %9, label %29, !llvm.loop !10

29:                                               ; preds = %9
  %.01.lcssa = phi i32 [ %26, %9 ]
  %30 = zext i32 %.026 to i64
  %31 = getelementptr inbounds [30 x i32], ptr %2, i64 %6, i64 %30
  store i32 %.01.lcssa, ptr %31, align 4, !handshake.name !13
  %32 = add nuw nsw i32 %.026, 1
  %exitcond = icmp ne i32 %32, 30
  br i1 %exitcond, label %7, label %33, !llvm.loop !14

33:                                               ; preds = %29
  %34 = add nuw nsw i32 %.037, 1
  %exitcond1 = icmp ne i32 %34, 30
  br i1 %exitcond1, label %4, label %35, !llvm.loop !15

35:                                               ; preds = %33
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  call void @srand(i32 noundef 13) #2
  br label %.preheader5

.preheader5:                                      ; preds = %10, %0
  %.017 = phi i32 [ 0, %0 ], [ %11, %10 ]
  br label %1

1:                                                ; preds = %1, %.preheader5
  %.026 = phi i32 [ 0, %.preheader5 ], [ %4, %1 ]
  %2 = call i32 @rand() #2
  %3 = call i32 @rand() #2
  %4 = add nuw nsw i32 %.026, 2
  %5 = icmp ult i32 %4, 30
  br i1 %5, label %1, label %.preheader5.1, !llvm.loop !16

.preheader5.1:                                    ; preds = %.preheader5.1, %1
  %.026.1 = phi i32 [ %8, %.preheader5.1 ], [ 0, %1 ]
  %6 = call i32 @rand() #2
  %7 = call i32 @rand() #2
  %8 = add nuw nsw i32 %.026.1, 2
  %9 = icmp ult i32 %8, 30
  br i1 %9, label %.preheader5.1, label %10, !llvm.loop !16

10:                                               ; preds = %.preheader5.1
  %11 = add nuw nsw i32 %.017, 2
  %12 = icmp ult i32 %11, 30
  br i1 %12, label %.preheader5, label %.preheader, !llvm.loop !17

.preheader:                                       ; preds = %22, %10
  %.039 = phi i32 [ %23, %22 ], [ 0, %10 ]
  br label %13

13:                                               ; preds = %13, %.preheader
  %.08 = phi i32 [ 0, %.preheader ], [ %16, %13 ]
  %14 = call i32 @rand() #2
  %15 = call i32 @rand() #2
  %16 = add nuw nsw i32 %.08, 2
  %17 = icmp ult i32 %16, 30
  br i1 %17, label %13, label %.preheader.1, !llvm.loop !18

.preheader.1:                                     ; preds = %.preheader.1, %13
  %.08.1 = phi i32 [ %20, %.preheader.1 ], [ 0, %13 ]
  %18 = call i32 @rand() #2
  %19 = call i32 @rand() #2
  %20 = add nuw nsw i32 %.08.1, 2
  %21 = icmp ult i32 %20, 30
  br i1 %21, label %.preheader.1, label %22, !llvm.loop !18

22:                                               ; preds = %.preheader.1
  %23 = add nuw nsw i32 %.039, 2
  %24 = icmp ult i32 %23, 30
  br i1 %24, label %.preheader, label %matrix.exit, !llvm.loop !19

matrix.exit:                                      ; preds = %22
  ret i32 0
}

; Function Attrs: nounwind
declare void @srand(i32 noundef) #1

; Function Attrs: nounwind
declare i32 @rand() #1

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"clang version 18.0.0 (git@github.com:EPFL-LAP/llvm-project.git b06546b8f001a888f346b38b9f3ae0da11efbff2)"}
!6 = !{!"load0"}
!7 = !{!"load1"}
!8 = !{!"load2"}
!9 = !{!"load3"}
!10 = distinct !{!10, !11, !12}
!11 = !{!"llvm.loop.mustprogress"}
!12 = !{!"llvm.loop.unroll.disable"}
!13 = !{!"store4"}
!14 = distinct !{!14, !11, !12}
!15 = distinct !{!15, !11, !12}
!16 = distinct !{!16, !11, !12}
!17 = distinct !{!17, !11, !12}
!18 = distinct !{!18, !11, !12}
!19 = distinct !{!19, !11, !12}
