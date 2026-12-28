; ModuleID = '/tmp/fe_exitmerge_iscfp6b9/out.ll'
source_filename = "build/frontend/gy7/comp/gy7.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @gy7(i32 noundef %bdcm.0, i32 noundef %bdcm.1) #0 {
bdcm.2:
  %.not8 = icmp eq i32 0, %bdcm.1
  br i1 %.not8, label %.loopexit, label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph, %bdcm.2
  %.09 = phi i32 [ %bdcm.10, %.lr.ph ], [ -2147483648, %bdcm.2 ]
  %bdcm.3 = mul i32 %.09, -1640531535
  %bdcm.4 = xor i32 %bdcm.3, %bdcm.1
  %bdcm.5 = ashr i32 %bdcm.4, 28
  %bdcm.6 = icmp sgt i32 %.09, -2147483608
  %bdcm.10 = add nuw nsw i32 %.09, 2
  %bdcm.11 = and i32 %bdcm.10, 254
  %.not = icmp eq i32 %bdcm.11, %bdcm.1
  %bdcm.go0 = select i1 %bdcm.6, i1 true, i1 %.not
  br i1 %bdcm.go0, label %bdcm.x0, label %.lr.ph, !llvm.loop !6

bdcm.x0:                                          ; preds = %.lr.ph
  br i1 %bdcm.6, label %bdcm.7, label %.loopexit

bdcm.7:                                           ; preds = %bdcm.x0
  %.lcssa = phi i32 [ %bdcm.5, %bdcm.x0 ]
  %bdcm.8 = mul i32 -2147483606, 5
  br label %.loopexit

.loopexit:                                        ; preds = %bdcm.7, %bdcm.x0, %bdcm.2
  %.04 = phi i32 [ -2147483606, %bdcm.7 ], [ -2147483648, %bdcm.2 ], [ %bdcm.10, %bdcm.x0 ]
  %.1 = phi i32 [ %.lcssa, %bdcm.7 ], [ 0, %bdcm.2 ], [ %bdcm.5, %bdcm.x0 ]
  %.01 = phi i32 [ %bdcm.8, %bdcm.7 ], [ -5, %bdcm.2 ], [ -5, %bdcm.x0 ]
  %bdcm.12 = xor i32 %bdcm.0, -1640531527
  %bdcm.13 = add i32 %.04, 33
  %bdcm.14 = add i32 %bdcm.13, %.01
  %bdcm.15 = add i32 %bdcm.14, %bdcm.12
  %bdcm.16 = xor i32 %bdcm.15, %.1
  %bdcm.17 = xor i32 %bdcm.16, %bdcm.12
  ret i32 %bdcm.17
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
.lr.ph.i.preheader:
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
