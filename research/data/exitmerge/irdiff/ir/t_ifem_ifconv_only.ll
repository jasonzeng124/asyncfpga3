; ModuleID = '/tmp/bot/tmp/exitmerge/fe_unroll_lm30i7i1/marked.ll'
source_filename = "build/frontend/t_ifem/comp/t_ifem.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @t_ifem(i32 noundef %bdci.0, ptr noundef %bdci.1) #0 {
bdci.2:
  br label %bdci.3

bdci.3:                                           ; preds = %bdci.34.1, %bdci.2
  %.021 = phi i32 [ 0, %bdci.2 ], [ %bdci.35.1, %bdci.34.1 ]
  %.0120 = phi i32 [ 0, %bdci.2 ], [ %.1.1, %bdci.34.1 ]
  %.0219 = phi i32 [ 0, %bdci.2 ], [ %.13.1, %bdci.34.1 ]
  %.0518 = phi i32 [ 0, %bdci.2 ], [ %.16.1, %bdci.34.1 ]
  %.0817 = phi i32 [ 0, %bdci.2 ], [ %.19.1, %bdci.34.1 ]
  %bdci.4 = zext i32 %.021 to i64
  %bdci.5 = getelementptr inbounds i32, ptr %bdci.1, i64 %bdci.4
  %bdci.6 = load i32, ptr %bdci.5, align 4
  %bdci.7 = icmp sgt i32 %bdci.6, 0
  %bdci.12 = mul nsw i32 %bdci.6, 3
  %bdci.13 = add nsw i32 %.0219, %bdci.12
  %bdci.14 = add nsw i32 %.0518, 1
  %bdci.15 = add nsw i32 %.0817, 2
  %bdci.19 = xor i32 %.0120, %bdci.6
  %bdci.24 = sub nsw i32 %.0219, %bdci.6
  %bdci.25 = add nsw i32 %bdci.24, 7
  %bdci.26 = add nsw i32 %.0518, 2
  %bdci.27 = add nsw i32 %.0817, -1
  %bdci.31 = add nsw i32 %.0120, %bdci.6
  %.19 = select i1 %bdci.7, i32 %bdci.15, i32 %bdci.27
  %.16 = select i1 %bdci.7, i32 %bdci.14, i32 %bdci.26
  %.13 = select i1 %bdci.7, i32 %bdci.13, i32 %bdci.25
  %.1 = select i1 %bdci.7, i32 %bdci.19, i32 %bdci.31
  %bdci.33 = icmp eq i32 %.13, %bdci.0
  br i1 %bdci.33, label %.loopexit, label %bdci.34

bdci.34:                                          ; preds = %bdci.3
  %bdci.35 = add nuw nsw i32 %.021, 1
  %bdci.4.1 = zext i32 %bdci.35 to i64
  %bdci.5.1 = getelementptr inbounds i32, ptr %bdci.1, i64 %bdci.4.1
  %bdci.6.1 = load i32, ptr %bdci.5.1, align 4
  %bdci.7.1 = icmp sgt i32 %bdci.6.1, 0
  %bdci.12.1 = mul nsw i32 %bdci.6.1, 3
  %bdci.13.1 = add nsw i32 %.13, %bdci.12.1
  %bdci.14.1 = add nsw i32 %.16, 1
  %bdci.15.1 = add nsw i32 %.19, 2
  %bdci.19.1 = xor i32 %.1, %bdci.6.1
  %bdci.24.1 = sub nsw i32 %.13, %bdci.6.1
  %bdci.25.1 = add nsw i32 %bdci.24.1, 7
  %bdci.26.1 = add nsw i32 %.16, 2
  %bdci.27.1 = add nsw i32 %.19, -1
  %bdci.31.1 = add nsw i32 %.1, %bdci.6.1
  %.19.1 = select i1 %bdci.7.1, i32 %bdci.15.1, i32 %bdci.27.1
  %.16.1 = select i1 %bdci.7.1, i32 %bdci.14.1, i32 %bdci.26.1
  %.13.1 = select i1 %bdci.7.1, i32 %bdci.13.1, i32 %bdci.25.1
  %.1.1 = select i1 %bdci.7.1, i32 %bdci.19.1, i32 %bdci.31.1
  %bdci.33.1 = icmp eq i32 %.13.1, %bdci.0
  br i1 %bdci.33.1, label %.loopexit, label %bdci.34.1

bdci.34.1:                                        ; preds = %bdci.34
  %bdci.35.1 = add nuw nsw i32 %.021, 2
  %bdci.36.1 = icmp ult i32 %bdci.35.1, 64
  br i1 %bdci.36.1, label %bdci.3, label %.loopexit, !llvm.loop !6

.loopexit:                                        ; preds = %bdci.34.1, %bdci.34, %bdci.3
  %.012 = phi i32 [ %.021, %bdci.3 ], [ %bdci.35, %bdci.34 ], [ 64, %bdci.34.1 ]
  %.210 = phi i32 [ %.19, %bdci.3 ], [ %.19.1, %bdci.34 ], [ %.19.1, %bdci.34.1 ]
  %.27 = phi i32 [ %.16, %bdci.3 ], [ %.16.1, %bdci.34 ], [ %.16.1, %bdci.34.1 ]
  %.24 = phi i32 [ %.13, %bdci.3 ], [ %.13.1, %bdci.34 ], [ %.13.1, %bdci.34.1 ]
  %.2 = phi i32 [ %.1, %bdci.3 ], [ %.1.1, %bdci.34 ], [ %.1.1, %bdci.34.1 ]
  %bdci.37 = mul nsw i32 %.24, 5
  %bdci.38 = add nsw i32 %bdci.37, %.012
  %bdci.39 = mul nsw i32 %.27, 7
  %bdci.40 = add nsw i32 %bdci.38, %bdci.39
  %bdci.41 = mul nsw i32 %.210, 11
  %bdci.42 = add nsw i32 %bdci.40, %bdci.41
  %bdci.43 = add nsw i32 %bdci.42, %.2
  ret i32 %bdci.43
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [64 x i32], align 16
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %8, %2 ]
  %3 = zext i32 %.01 to i64
  %4 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %3
  store i32 %.01, ptr %4, align 4
  %5 = add nuw nsw i32 %.01, 1
  %6 = zext i32 %5 to i64
  %7 = getelementptr inbounds [64 x i32], ptr %1, i64 0, i64 %6
  store i32 %5, ptr %7, align 4
  %8 = add nuw nsw i32 %.01, 2
  %9 = icmp ult i32 %8, 64
  br i1 %9, label %2, label %t_ifem.exit, !llvm.loop !9

t_ifem.exit:                                      ; preds = %2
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
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.mustprogress"}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !7, !8}
