; ModuleID = 'build/frontend/ns_search/comp/clang.opt.ll'
source_filename = "build/frontend/ns_search/comp/ns_search.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @ns_search(i32 noundef %bdcp.0, ptr noundef %bdcp.1, ptr noundef %bdcp.2) #0 {
bdcp.3:
  br label %bdcp.4

bdcp.4:                                           ; preds = %bdcp.38, %bdcp.3
  %.0412 = phi i32 [ 0, %bdcp.3 ], [ %bdcp.39, %bdcp.38 ]
  %bdcp.5 = zext i32 %.0412 to i64
  br label %bdcp.6

bdcp.6:                                           ; preds = %bdcp.35, %bdcp.4
  %.0311 = phi i32 [ 0, %bdcp.4 ], [ %bdcp.36, %bdcp.35 ]
  %bdcp.7 = zext i32 %.0311 to i64
  br label %bdcp.8

bdcp.8:                                           ; preds = %bdcp.32, %bdcp.6
  %.0210 = phi i32 [ 0, %bdcp.6 ], [ %bdcp.33, %bdcp.32 ]
  %bdcp.9 = zext i32 %.0210 to i64
  %bdcpf0.p0 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %bdcp.1, i64 %bdcp.5, i64 %bdcp.7, i64 %bdcp.9, i64 0
  %bdcpf0.v0 = load i32, ptr %bdcpf0.p0, align 4, !handshake.name !6
  br label %bdcp.10

bdcp.10:                                          ; preds = %bdcp.10, %bdcp.8
  %.019 = phi i32 [ 0, %bdcp.8 ], [ %bdcp.30, %bdcp.10 ]
  %bdcpf0.v = phi i32 [ %bdcpf0.v0, %bdcp.8 ], [ %bdcpf0.vn, %bdcp.10 ]
  %bdcp.30 = add nuw nsw i32 %.019, 1
  %bdcp.31 = icmp ult i32 %bdcp.30, 5
  %bdcpf0.i = select i1 %bdcp.31, i32 %bdcp.30, i32 %.019
  %bdcpf0.x = zext i32 %bdcpf0.i to i64
  %bdcpf0.p = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %bdcp.1, i64 %bdcp.5, i64 %bdcp.7, i64 %bdcp.9, i64 %bdcpf0.x
  %bdcpf0.vn = load i32, ptr %bdcpf0.p, align 4, !handshake.name !7
  %bdcp.14 = icmp eq i32 %bdcpf0.v, %bdcp.0
  %bdcm.go0 = select i1 %bdcp.14, i1 false, i1 %bdcp.31
  br i1 %bdcm.go0, label %bdcp.10, label %bdcm.x0, !llvm.loop !8

bdcm.x0:                                          ; preds = %bdcp.10
  br i1 %bdcp.14, label %bdcp.15, label %bdcp.32

bdcp.15:                                          ; preds = %bdcm.x0
  %.04.lcssa8 = phi i32 [ %.0412, %bdcm.x0 ]
  %.03.lcssa7 = phi i32 [ %.0311, %bdcm.x0 ]
  %.02.lcssa6 = phi i32 [ %.0210, %bdcm.x0 ]
  %.01.lcssa5 = phi i32 [ %.019, %bdcm.x0 ]
  %bdcp.16 = zext i32 %.04.lcssa8 to i64
  %bdcp.17 = zext i32 %.03.lcssa7 to i64
  %bdcp.18 = zext i32 %.02.lcssa6 to i64
  %bdcp.19 = zext i32 %.01.lcssa5 to i64
  %bdcp.20 = getelementptr inbounds [5 x [5 x [5 x i32]]], ptr %bdcp.2, i64 %bdcp.16, i64 %bdcp.17, i64 %bdcp.18, i64 %bdcp.19
  %bdcp.21 = load i32, ptr %bdcp.20, align 4, !handshake.name !10
  %bdcp.28 = add nsw i32 %bdcp.21, %bdcpf0.v
  br label %.loopexit

bdcp.32:                                          ; preds = %bdcm.x0
  %bdcp.33 = add nuw nsw i32 %.0210, 1
  %bdcp.34 = icmp ult i32 %bdcp.33, 5
  br i1 %bdcp.34, label %bdcp.8, label %bdcp.35, !llvm.loop !11

bdcp.35:                                          ; preds = %bdcp.32
  %bdcp.36 = add nuw nsw i32 %.0311, 1
  %bdcp.37 = icmp ult i32 %bdcp.36, 5
  br i1 %bdcp.37, label %bdcp.6, label %bdcp.38, !llvm.loop !12

bdcp.38:                                          ; preds = %bdcp.35
  %bdcp.39 = add nuw nsw i32 %.0412, 1
  %bdcp.40 = icmp ult i32 %bdcp.39, 5
  br i1 %bdcp.40, label %bdcp.4, label %.loopexit, !llvm.loop !13

.loopexit:                                        ; preds = %bdcp.38, %bdcp.15
  %.0 = phi i32 [ %bdcp.28, %bdcp.15 ], [ -1, %bdcp.38 ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [5 x [5 x [5 x [5 x i32]]]], align 16
  br label %2

2:                                                ; preds = %19, %0
  %.028 = phi i32 [ 0, %0 ], [ %20, %19 ]
  %3 = zext i32 %.028 to i64
  br label %4

4:                                                ; preds = %16, %2
  %.037 = phi i32 [ 0, %2 ], [ %17, %16 ]
  %5 = zext i32 %.037 to i64
  br label %6

6:                                                ; preds = %13, %4
  %.016 = phi i32 [ 0, %4 ], [ %14, %13 ]
  %7 = zext i32 %.016 to i64
  br label %8

8:                                                ; preds = %8, %6
  %.05 = phi i32 [ 0, %6 ], [ %11, %8 ]
  %9 = zext i32 %.05 to i64
  %10 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %1, i64 0, i64 %3, i64 %5, i64 %7, i64 %9
  store i32 %.028, ptr %10, align 4, !handshake.name !14, !dep.op !15
  %11 = add nuw nsw i32 %.05, 1
  %12 = icmp ult i32 %11, 5
  br i1 %12, label %8, label %13, !llvm.loop !18

13:                                               ; preds = %8
  %14 = add nuw nsw i32 %.016, 1
  %15 = icmp ult i32 %14, 5
  br i1 %15, label %6, label %16, !llvm.loop !19

16:                                               ; preds = %13
  %17 = add nuw nsw i32 %.037, 1
  %18 = icmp ult i32 %17, 5
  br i1 %18, label %4, label %19, !llvm.loop !20

19:                                               ; preds = %16
  %20 = add nuw nsw i32 %.028, 1
  %21 = icmp ult i32 %20, 5
  br i1 %21, label %2, label %22, !llvm.loop !21

22:                                               ; preds = %19
  %23 = getelementptr inbounds [5 x [5 x [5 x [5 x i32]]]], ptr %1, i64 0, i64 4, i64 4, i64 4, i64 4
  store i32 401, ptr %23, align 16, !handshake.name !22, !dep.op !23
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
  %33 = load i32, ptr %32, align 4, !handshake.name !25
  %34 = icmp eq i32 %33, 400
  br i1 %34, label %ns_search.exit, label %35

35:                                               ; preds = %30
  %36 = add nuw nsw i32 %.019.i, 1
  %37 = icmp ult i32 %.019.i, 4
  br i1 %37, label %30, label %38, !llvm.loop !8

38:                                               ; preds = %35
  %39 = add nuw nsw i32 %.0210.i, 1
  %40 = icmp ult i32 %.0210.i, 4
  br i1 %40, label %28, label %41, !llvm.loop !11

41:                                               ; preds = %38
  %42 = add nuw nsw i32 %.0311.i, 1
  %43 = icmp ult i32 %.0311.i, 4
  br i1 %43, label %26, label %44, !llvm.loop !12

44:                                               ; preds = %41
  %45 = add nuw nsw i32 %.0412.i, 1
  %46 = icmp ult i32 %.0412.i, 4
  br i1 %46, label %24, label %ns_search.exit, !llvm.loop !13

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
!6 = !{!"load0"}
!7 = !{!"load1"}
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"load2"}
!11 = distinct !{!11, !9}
!12 = distinct !{!12, !9}
!13 = distinct !{!13, !9}
!14 = !{!"store3"}
!15 = !{!16, !17}
!16 = !{!"load5", !"0", !"0"}
!17 = !{!"store4", !"0", !"0"}
!18 = distinct !{!18, !9}
!19 = distinct !{!19, !9}
!20 = distinct !{!20, !9}
!21 = distinct !{!21, !9}
!22 = !{!"store4"}
!23 = !{!24, !16}
!24 = !{!"store3", !"0", !"0"}
!25 = !{!"load5"}
