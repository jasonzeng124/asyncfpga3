; ModuleID = '/tmp/bot/tmp/exitwide/fe_exitmerge__ctxbtua/out.ll'
source_filename = "build/frontend/expint/comp/expint.c"

; Function Attrs: nounwind uwtable
define dso_local i64 @foo(i64 noundef %0) #0 {
  %2 = add i64 %0, 8
  %3 = mul i64 %2, %0
  %4 = sub nsw i64 4, %0
  %5 = shl i64 %3, %4
  ret i64 %5
}

; Function Attrs: nounwind uwtable
define dso_local i32 @expint(i32 noundef %bdcm.0, i64 noundef %bdcm.1) #0 {
bdcm.2:
  %bdcm.3 = add nsw i32 %bdcm.0, -1
  %bdcm.4 = icmp sgt i64 %bdcm.1, 1
  br i1 %bdcm.4, label %bdcm.5, label %bdcm.32

bdcm.5:                                           ; preds = %bdcm.2
  %bdcm.6 = sext i32 %bdcm.0 to i64
  %bdcm.7 = add nsw i64 %bdcm.6, %bdcm.1
  br label %bdcm.10

bdcm.10:                                          ; preds = %bdcm.10, %bdcm.5
  %.0325 = phi i32 [ 1, %bdcm.5 ], [ %bdcm.25, %bdcm.10 ]
  %.0624 = phi i64 [ 30000000, %bdcm.5 ], [ %bdcm.23, %bdcm.10 ]
  %.0823 = phi i64 [ %bdcm.7, %bdcm.5 ], [ %bdcm.15, %bdcm.10 ]
  %.09.off022 = phi i32 [ 2000000, %bdcm.5 ], [ %extract.t, %bdcm.10 ]
  %.01021 = phi i64 [ 30000000, %bdcm.5 ], [ %bdcm.18, %bdcm.10 ]
  %bdcm.11 = add nsw i32 %bdcm.3, %.0325
  %bdcm.12 = mul i32 %.0325, %bdcm.11
  %bdcm.13 = sub i32 0, %bdcm.12
  %bdcm.14 = sext i32 %bdcm.13 to i64
  %bdcm.15 = add nsw i64 %.0823, 2
  %bdcm.16 = mul nsw i64 %.01021, %bdcm.14
  %bdcm.17 = add nsw i64 %bdcm.16, %bdcm.15
  %bdcm.18 = mul nsw i64 %bdcm.17, 10
  %bdcm.19 = sdiv i32 %bdcm.13, %.09.off022
  %bdcm.20 = sext i32 %bdcm.19 to i64
  %bdcm.21 = add nsw i64 %bdcm.15, %bdcm.20
  %bdcm.22 = mul nsw i64 %bdcm.21, %bdcm.18
  %bdcm.23 = mul nsw i64 %.0624, %bdcm.22
  %bdcm.24 = icmp slt i64 %bdcm.22, 10000
  %bdcm.25 = add nuw nsw i32 %.0325, 1
  %extract.t = trunc i64 %bdcm.21 to i32
  %bdcm.9 = icmp ult i32 %bdcm.25, 101
  %bdcm.go0 = select i1 %bdcm.24, i1 false, i1 %bdcm.9
  br i1 %bdcm.go0, label %bdcm.10, label %bdcm.x0, !llvm.loop !6

bdcm.x0:                                          ; preds = %bdcm.10
  br i1 %bdcm.24, label %bdcm.26, label %.loopexit

bdcm.26:                                          ; preds = %bdcm.x0
  %.lcssa = phi i64 [ %bdcm.23, %bdcm.x0 ]
  %bdcm.27 = mul i64 %.lcssa, %bdcm.1
  %bdcm.28 = sub i64 0, %bdcm.27
  %bdcm.29 = lshr i64 %bdcm.28, 32
  %bdcm.30 = xor i64 %bdcm.29, %bdcm.28
  %bdcm.31 = trunc i64 %bdcm.30 to i32
  br label %bdcm.64

bdcm.32:                                          ; preds = %bdcm.2
  %.not = icmp eq i32 %bdcm.3, 0
  %bdcm.33 = select i1 %.not, i32 1000, i32 2
  %bdcm.34 = zext i32 %bdcm.33 to i64
  %bdcm.35 = trunc i64 %bdcm.1 to i32
  %bdcm.36 = sub i32 0, %bdcm.35
  br label %bdcm.37

bdcm.37:                                          ; preds = %bdcm.57, %bdcm.32
  %.0120 = phi i64 [ %bdcm.34, %bdcm.32 ], [ %bdcm.58, %bdcm.57 ]
  %.1419 = phi i32 [ 1, %bdcm.32 ], [ %bdcm.59, %bdcm.57 ]
  %.0718 = phi i64 [ 1, %bdcm.32 ], [ %bdcm.40, %bdcm.57 ]
  %bdcm.38 = sdiv i32 %bdcm.36, %.1419
  %bdcm.39 = sext i32 %bdcm.38 to i64
  %bdcm.40 = mul nsw i64 %.0718, %bdcm.39
  %.not12 = icmp eq i32 %.1419, %bdcm.3
  br i1 %.not12, label %.preheader, label %bdcm.41

.preheader:                                       ; preds = %bdcm.37
  %.not13.not15 = icmp slt i32 1, %bdcm.0
  br i1 %.not13.not15, label %.lr.ph, label %._crit_edge

bdcm.41:                                          ; preds = %bdcm.37
  %bdcm.42 = trunc i64 %bdcm.40 to i32
  %bdcm.43 = sub i32 0, %bdcm.42
  %bdcm.44 = sub nsw i32 %.1419, %bdcm.3
  %bdcm.45 = sdiv i32 %bdcm.43, %bdcm.44
  %bdcm.46 = sext i32 %bdcm.45 to i64
  br label %bdcm.57

.lr.ph:                                           ; preds = %.lr.ph, %.preheader
  %.0217 = phi i64 [ %bdcm.49, %.lr.ph ], [ 255, %.preheader ]
  %.0516 = phi i32 [ %bdcm.50, %.lr.ph ], [ 1, %.preheader ]
  %bdcm.47 = add nsw i32 %.0516, %bdcm.3
  %bdcm.48 = sext i32 %bdcm.47 to i64
  %bdcm.49 = add nsw i64 %.0217, %bdcm.48
  %bdcm.50 = add nuw nsw i32 %.0516, 1
  %.not13.not = icmp slt i32 %bdcm.50, %bdcm.0
  br i1 %.not13.not, label %.lr.ph, label %._crit_edge, !llvm.loop !8

._crit_edge:                                      ; preds = %.lr.ph, %.preheader
  %.02.lcssa = phi i64 [ 255, %.preheader ], [ %bdcm.49, %.lr.ph ]
  %bdcm.51 = add i64 %bdcm.1, 8
  %bdcm.52 = mul i64 %bdcm.51, %bdcm.1
  %bdcm.53 = sub nsw i64 4, %bdcm.1
  %bdcm.54 = shl i64 %bdcm.52, %bdcm.53
  %bdcm.55 = mul nsw i64 %bdcm.40, %bdcm.54
  %bdcm.56 = add nsw i64 %.02.lcssa, %bdcm.55
  br label %bdcm.57

bdcm.57:                                          ; preds = %._crit_edge, %bdcm.41
  %.011 = phi i64 [ %bdcm.46, %bdcm.41 ], [ %bdcm.56, %._crit_edge ]
  %bdcm.58 = add nsw i64 %.0120, %.011
  %bdcm.59 = add nuw nsw i32 %.1419, 1
  %bdcm.60 = icmp ult i32 %bdcm.59, 101
  br i1 %bdcm.60, label %bdcm.37, label %.loopexit, !llvm.loop !9

.loopexit:                                        ; preds = %bdcm.57, %bdcm.x0
  %.1 = phi i64 [ undef, %bdcm.x0 ], [ %bdcm.58, %bdcm.57 ]
  %bdcm.61 = lshr i64 %.1, 32
  %bdcm.62 = xor i64 %.1, %bdcm.61
  %bdcm.63 = trunc i64 %bdcm.62 to i32
  br label %bdcm.64

bdcm.64:                                          ; preds = %.loopexit, %bdcm.26
  %.0 = phi i32 [ %bdcm.31, %bdcm.26 ], [ %bdcm.63, %.loopexit ]
  ret i32 %.0
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = call i32 @expint(i32 noundef 50, i64 noundef 1)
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
