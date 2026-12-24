; ModuleID = '/tmp/bot/tmp/fe_unroll_yjk91kx8/marked.ll'
source_filename = "build/frontend/fibcall/comp/fibcall.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @fibcall(i32 noundef %0) #0 {
  %.not3 = icmp sgt i32 2, %0
  br i1 %.not3, label %._crit_edge, label %.lr.ph.preheader

.lr.ph.preheader:                                 ; preds = %1
  %2 = add i32 %0, -1
  %3 = add i32 %0, -2
  %xtraiter = and i32 %2, 1
  %4 = icmp ult i32 %3, 1
  br i1 %4, label %._crit_edge.loopexit.unr-lcssa, label %.lr.ph.preheader.new

.lr.ph.preheader.new:                             ; preds = %.lr.ph.preheader
  %unroll_iter = sub i32 %2, %xtraiter
  br label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph, %.lr.ph.preheader.new
  %.06 = phi i32 [ 0, %.lr.ph.preheader.new ], [ %5, %.lr.ph ]
  %.024 = phi i32 [ 1, %.lr.ph.preheader.new ], [ %6, %.lr.ph ]
  %niter = phi i32 [ 0, %.lr.ph.preheader.new ], [ %niter.next.1, %.lr.ph ]
  %5 = add nsw i32 %.024, %.06
  %6 = add nsw i32 %5, %.024
  %niter.next.1 = add i32 %niter, 2
  %niter.ncmp.1 = icmp eq i32 %niter.next.1, %unroll_iter
  br i1 %niter.ncmp.1, label %._crit_edge.loopexit.unr-lcssa, label %.lr.ph, !llvm.loop !6

._crit_edge.loopexit.unr-lcssa:                   ; preds = %.lr.ph, %.lr.ph.preheader
  %.lcssa.ph = phi i32 [ 0, %.lr.ph.preheader ], [ %6, %.lr.ph ]
  %.06.unr = phi i32 [ 0, %.lr.ph.preheader ], [ %5, %.lr.ph ]
  %.024.unr = phi i32 [ 1, %.lr.ph.preheader ], [ %6, %.lr.ph ]
  %lcmp.mod = icmp ne i32 %xtraiter, 0
  %7 = add nsw i32 %.024.unr, %.06.unr
  %.lcssa = select i1 %lcmp.mod, i32 %7, i32 %.lcssa.ph
  br label %._crit_edge

._crit_edge:                                      ; preds = %._crit_edge.loopexit.unr-lcssa, %1
  %.02.lcssa = phi i32 [ 1, %1 ], [ %.lcssa, %._crit_edge.loopexit.unr-lcssa ]
  ret i32 %.02.lcssa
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
