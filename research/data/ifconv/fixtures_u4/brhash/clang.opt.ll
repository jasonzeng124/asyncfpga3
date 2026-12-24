; ModuleID = '/tmp/bot/tmp/ifab/fe_unroll_av3mfpt_/marked.ll'
source_filename = "build/frontend/brhash/comp/brhash.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @brhash(i32 noundef %bdci.0, i32 noundef %bdci.1) #0 {
bdci.2:
  %bdci.3 = icmp slt i32 0, %bdci.1
  br i1 %bdci.3, label %.lr.ph.preheader, label %._crit_edge

.lr.ph.preheader:                                 ; preds = %bdci.2
  %0 = add i32 %bdci.1, -1
  %xtraiter = and i32 %bdci.1, 3
  %1 = icmp ult i32 %0, 3
  br i1 %1, label %._crit_edge.loopexit.unr-lcssa, label %.lr.ph.preheader.new

.lr.ph.preheader.new:                             ; preds = %.lr.ph.preheader
  %unroll_iter = sub i32 %bdci.1, %xtraiter
  %2 = add i32 %unroll_iter, -4
  %3 = lshr i32 %2, 2
  %4 = shl nuw i32 %3, 2
  br label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph, %.lr.ph.preheader.new
  %.03 = phi i32 [ 0, %.lr.ph.preheader.new ], [ %bdci.22.3, %.lr.ph ]
  %.012 = phi i32 [ %bdci.0, %.lr.ph.preheader.new ], [ %.1.3, %.lr.ph ]
  %bdci.4 = and i32 %.012, 1
  %.not = icmp eq i32 %bdci.4, 0
  %bdci.13 = shl i32 %.012, 9
  %bdci.14 = xor i32 %.012, %bdci.13
  %bdci.15 = lshr i32 %bdci.14, 2
  %bdci.16 = shl nuw i32 %.03, 1
  %bdci.17 = add i32 %bdci.15, %bdci.16
  %bdci.18 = shl i32 %bdci.17, 5
  %bdci.19 = xor i32 %bdci.17, %bdci.18
  %bdci.20 = xor i32 %bdci.19, 625341585
  %bdci.6 = lshr i32 %.012, 1
  %bdci.7 = xor i32 %bdci.6, -306674912
  %bdci.8 = mul i32 %bdci.7, 17
  %bdci.9 = add i32 %bdci.8, %.03
  %bdci.10 = lshr i32 %bdci.9, 13
  %bdci.11 = xor i32 %bdci.9, %bdci.10
  %.1 = select i1 %.not, i32 %bdci.20, i32 %bdci.11
  %bdci.22 = add nuw nsw i32 %.03, 1
  %bdci.4.1 = and i32 %.1, 1
  %.not.1 = icmp eq i32 %bdci.4.1, 0
  %bdci.13.1 = shl i32 %.1, 9
  %bdci.14.1 = xor i32 %.1, %bdci.13.1
  %bdci.15.1 = lshr i32 %bdci.14.1, 2
  %bdci.16.1 = shl nuw i32 %bdci.22, 1
  %bdci.17.1 = add i32 %bdci.15.1, %bdci.16.1
  %bdci.18.1 = shl i32 %bdci.17.1, 5
  %bdci.19.1 = xor i32 %bdci.17.1, %bdci.18.1
  %bdci.20.1 = xor i32 %bdci.19.1, 625341585
  %bdci.6.1 = lshr i32 %.1, 1
  %bdci.7.1 = xor i32 %bdci.6.1, -306674912
  %bdci.8.1 = mul i32 %bdci.7.1, 17
  %bdci.9.1 = add i32 %bdci.8.1, %bdci.22
  %bdci.10.1 = lshr i32 %bdci.9.1, 13
  %bdci.11.1 = xor i32 %bdci.9.1, %bdci.10.1
  %.1.1 = select i1 %.not.1, i32 %bdci.20.1, i32 %bdci.11.1
  %bdci.22.1 = add nuw nsw i32 %.03, 2
  %bdci.4.2 = and i32 %.1.1, 1
  %.not.2 = icmp eq i32 %bdci.4.2, 0
  %bdci.13.2 = shl i32 %.1.1, 9
  %bdci.14.2 = xor i32 %.1.1, %bdci.13.2
  %bdci.15.2 = lshr i32 %bdci.14.2, 2
  %bdci.16.2 = shl nuw i32 %bdci.22.1, 1
  %bdci.17.2 = add i32 %bdci.15.2, %bdci.16.2
  %bdci.18.2 = shl i32 %bdci.17.2, 5
  %bdci.19.2 = xor i32 %bdci.17.2, %bdci.18.2
  %bdci.20.2 = xor i32 %bdci.19.2, 625341585
  %bdci.6.2 = lshr i32 %.1.1, 1
  %bdci.7.2 = xor i32 %bdci.6.2, -306674912
  %bdci.8.2 = mul i32 %bdci.7.2, 17
  %bdci.9.2 = add i32 %bdci.8.2, %bdci.22.1
  %bdci.10.2 = lshr i32 %bdci.9.2, 13
  %bdci.11.2 = xor i32 %bdci.9.2, %bdci.10.2
  %.1.2 = select i1 %.not.2, i32 %bdci.20.2, i32 %bdci.11.2
  %bdci.22.2 = add nuw nsw i32 %.03, 3
  %bdci.4.3 = and i32 %.1.2, 1
  %.not.3 = icmp eq i32 %bdci.4.3, 0
  %bdci.13.3 = shl i32 %.1.2, 9
  %bdci.14.3 = xor i32 %.1.2, %bdci.13.3
  %bdci.15.3 = lshr i32 %bdci.14.3, 2
  %bdci.16.3 = shl nuw i32 %bdci.22.2, 1
  %bdci.17.3 = add i32 %bdci.15.3, %bdci.16.3
  %bdci.18.3 = shl i32 %bdci.17.3, 5
  %bdci.19.3 = xor i32 %bdci.17.3, %bdci.18.3
  %bdci.20.3 = xor i32 %bdci.19.3, 625341585
  %bdci.6.3 = lshr i32 %.1.2, 1
  %bdci.7.3 = xor i32 %bdci.6.3, -306674912
  %bdci.8.3 = mul i32 %bdci.7.3, 17
  %bdci.9.3 = add i32 %bdci.8.3, %bdci.22.2
  %bdci.10.3 = lshr i32 %bdci.9.3, 13
  %bdci.11.3 = xor i32 %bdci.9.3, %bdci.10.3
  %.1.3 = select i1 %.not.3, i32 %bdci.20.3, i32 %bdci.11.3
  %bdci.22.3 = add i32 %.03, 4
  %niter.ncmp.3 = icmp ne i32 %bdci.22.3, %unroll_iter
  br i1 %niter.ncmp.3, label %.lr.ph, label %._crit_edge.loopexit.unr-lcssa.loopexit, !llvm.loop !6

._crit_edge.loopexit.unr-lcssa.loopexit:          ; preds = %.lr.ph
  %.1.lcssa.ph.ph = phi i32 [ %.1.3, %.lr.ph ]
  %5 = add i32 %4, 4
  br label %._crit_edge.loopexit.unr-lcssa

._crit_edge.loopexit.unr-lcssa:                   ; preds = %._crit_edge.loopexit.unr-lcssa.loopexit, %.lr.ph.preheader
  %.1.lcssa.ph = phi i32 [ 0, %.lr.ph.preheader ], [ %.1.lcssa.ph.ph, %._crit_edge.loopexit.unr-lcssa.loopexit ]
  %.03.unr = phi i32 [ 0, %.lr.ph.preheader ], [ %5, %._crit_edge.loopexit.unr-lcssa.loopexit ]
  %.012.unr = phi i32 [ %bdci.0, %.lr.ph.preheader ], [ %.1.lcssa.ph.ph, %._crit_edge.loopexit.unr-lcssa.loopexit ]
  %lcmp.mod = icmp ne i32 %xtraiter, 0
  br i1 %lcmp.mod, label %.lr.ph.epil, label %._crit_edge

.lr.ph.epil:                                      ; preds = %._crit_edge.loopexit.unr-lcssa, %.lr.ph.epil
  %.03.epil = phi i32 [ %bdci.22.epil, %.lr.ph.epil ], [ %.03.unr, %._crit_edge.loopexit.unr-lcssa ]
  %.012.epil = phi i32 [ %.1.epil, %.lr.ph.epil ], [ %.012.unr, %._crit_edge.loopexit.unr-lcssa ]
  %epil.iter = phi i32 [ %epil.iter.next, %.lr.ph.epil ], [ 0, %._crit_edge.loopexit.unr-lcssa ]
  %bdci.4.epil = and i32 %.012.epil, 1
  %.not.epil = icmp eq i32 %bdci.4.epil, 0
  %bdci.13.epil = shl i32 %.012.epil, 9
  %bdci.14.epil = xor i32 %.012.epil, %bdci.13.epil
  %bdci.15.epil = lshr i32 %bdci.14.epil, 2
  %bdci.16.epil = shl nuw i32 %.03.epil, 1
  %bdci.17.epil = add i32 %bdci.15.epil, %bdci.16.epil
  %bdci.18.epil = shl i32 %bdci.17.epil, 5
  %bdci.19.epil = xor i32 %bdci.17.epil, %bdci.18.epil
  %bdci.20.epil = xor i32 %bdci.19.epil, 625341585
  %bdci.6.epil = lshr i32 %.012.epil, 1
  %bdci.7.epil = xor i32 %bdci.6.epil, -306674912
  %bdci.8.epil = mul i32 %bdci.7.epil, 17
  %bdci.9.epil = add i32 %bdci.8.epil, %.03.epil
  %bdci.10.epil = lshr i32 %bdci.9.epil, 13
  %bdci.11.epil = xor i32 %bdci.9.epil, %bdci.10.epil
  %.1.epil = select i1 %.not.epil, i32 %bdci.20.epil, i32 %bdci.11.epil
  %bdci.22.epil = add nuw nsw i32 %.03.epil, 1
  %epil.iter.next = add nuw nsw i32 %epil.iter, 1
  %epil.iter.cmp = icmp ne i32 %epil.iter.next, %xtraiter
  br i1 %epil.iter.cmp, label %.lr.ph.epil, label %._crit_edge, !llvm.loop !9

._crit_edge:                                      ; preds = %._crit_edge.loopexit.unr-lcssa, %.lr.ph.epil, %bdci.2
  %.01.lcssa = phi i32 [ %bdci.0, %bdci.2 ], [ %.1.lcssa.ph, %._crit_edge.loopexit.unr-lcssa ], [ %.1.epil, %.lr.ph.epil ]
  ret i32 %.01.lcssa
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
!9 = distinct !{!9, !8}
