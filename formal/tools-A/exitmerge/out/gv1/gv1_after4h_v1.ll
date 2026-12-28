; ModuleID = '/tmp/fe_exitmerge_31n_ney0/out.ll'
source_filename = "build/frontend/gv1/comp/gv1.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @gv1(i32 noundef %bdcm.0, i32 noundef %bdcm.1) #0 {
bdcm.2:
  %bdcm.3 = icmp slt i32 -2147483648, %bdcm.1
  br i1 %bdcm.3, label %.lr.ph, label %.loopexit

.lr.ph:                                           ; preds = %.lr.ph, %bdcm.2
  %.08 = phi i32 [ %bdcm.11, %.lr.ph ], [ -2147483648, %bdcm.2 ]
  %bdcm.4 = mul i32 %.08, -1640531535
  %bdcm.5 = xor i32 %bdcm.4, %bdcm.1
  %bdcm.6 = ashr i32 %bdcm.5, 28
  %bdcm.7 = icmp sgt i32 %.08, -2147483608
  %bdcm.11 = add nuw nsw i32 %.08, 2
  %bdcm.12 = icmp slt i32 %bdcm.11, %bdcm.1
  %bdcm.go0 = select i1 %bdcm.7, i1 false, i1 %bdcm.12
  br i1 %bdcm.go0, label %.lr.ph, label %bdcm.x0, !llvm.loop !6

bdcm.x0:                                          ; preds = %.lr.ph
  br i1 %bdcm.7, label %bdcm.8, label %.loopexit

bdcm.8:                                           ; preds = %bdcm.x0
  %.lcssa = phi i32 [ %bdcm.6, %bdcm.x0 ]
  %bdcm.9 = mul i32 -2147483606, 5
  br label %.loopexit

.loopexit:                                        ; preds = %bdcm.8, %bdcm.x0, %bdcm.2
  %.04 = phi i32 [ -2147483606, %bdcm.8 ], [ -2147483648, %bdcm.2 ], [ %bdcm.11, %bdcm.x0 ]
  %.1 = phi i32 [ %.lcssa, %bdcm.8 ], [ 0, %bdcm.2 ], [ %bdcm.6, %bdcm.x0 ]
  %.01 = phi i32 [ %bdcm.9, %bdcm.8 ], [ -5, %bdcm.2 ], [ -5, %bdcm.x0 ]
  %bdcm.13 = xor i32 %bdcm.0, -1640531527
  %bdcm.14 = add i32 %.04, 33
  %bdcm.15 = add i32 %bdcm.14, %.01
  %bdcm.16 = add i32 %bdcm.15, %bdcm.13
  %bdcm.17 = xor i32 %bdcm.16, %.1
  %bdcm.18 = xor i32 %bdcm.17, %bdcm.13
  ret i32 %bdcm.18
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
