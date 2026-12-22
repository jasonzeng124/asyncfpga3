; ModuleID = '/tmp/bot/tmp/exitmerge/fe_exitmerge_bfpdccg7/out.ll'
source_filename = "build/frontend/binary_search/comp/binary_search.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @binary_search(i32 noundef %bdcm.0, ptr noundef %bdcm.1) #0 {
bdcm.2:
  br label %bdcm.3

bdcm.3:                                           ; preds = %bdcm.3, %bdcm.2
  %.049 = phi i32 [ 0, %bdcm.2 ], [ %bdcm.9, %bdcm.3 ]
  %bdcm.4 = zext i32 %.049 to i64
  %bdcm.5 = getelementptr inbounds i32, ptr %bdcm.1, i64 %bdcm.4
  %bdcm.6 = load i32, ptr %bdcm.5, align 4
  %bdcm.7 = icmp eq i32 %bdcm.6, %bdcm.0
  %bdcm.9 = add nuw nsw i32 %.049, 2
  %bdcm.10 = icmp ult i32 %bdcm.9, 101
  %bdcm.go0 = select i1 %bdcm.7, i1 false, i1 %bdcm.10
  br i1 %bdcm.go0, label %bdcm.3, label %.loopexit6, !llvm.loop !6

.loopexit6:                                       ; preds = %bdcm.3
  %.02 = select i1 %bdcm.7, i32 %bdcm.9, i32 -1
  br label %bdcm.11

bdcm.11:                                          ; preds = %bdcm.11, %.loopexit6
  %.0110 = phi i32 [ 1, %.loopexit6 ], [ %bdcm.17, %bdcm.11 ]
  %bdcm.12 = zext i32 %.0110 to i64
  %bdcm.13 = getelementptr inbounds i32, ptr %bdcm.1, i64 %bdcm.12
  %bdcm.14 = load i32, ptr %bdcm.13, align 4
  %bdcm.15 = icmp eq i32 %bdcm.14, %bdcm.0
  %bdcm.17 = add nuw nsw i32 %.0110, 2
  %bdcm.18 = icmp ult i32 %bdcm.17, 101
  %bdcm.go1 = select i1 %bdcm.15, i1 false, i1 %bdcm.18
  br i1 %bdcm.go1, label %bdcm.11, label %.loopexit, !llvm.loop !8

.loopexit:                                        ; preds = %bdcm.11
  %.03 = select i1 %bdcm.15, i32 %bdcm.17, i32 -1
  %.not = icmp eq i32 %.02, -1
  %.not5 = icmp eq i32 %.03, -1
  %spec.select = select i1 %.not5, i32 -1, i32 %.03
  %.1 = select i1 %.not, i32 %spec.select, i32 %.02
  ret i32 %.1
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [101 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %5, %2 ]
  %3 = zext i32 %.01 to i64
  %4 = getelementptr inbounds [101 x i32], ptr %1, i64 0, i64 %3
  store i32 %.01, ptr %4, align 4
  %5 = add nuw nsw i32 %.01, 1
  %6 = icmp ult i32 %5, 101
  br i1 %6, label %2, label %binary_search.exit, !llvm.loop !9

binary_search.exit:                               ; preds = %2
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
