; ModuleID = '/tmp/bot/tmp/ifab/fe_predicate_5u9cd1jt/out.ll'
source_filename = "build/frontend/xbingcd/comp/xbingcd.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @xbingcd(i64 noundef %bdci.0, i64 noundef %bdci.1) #0 {
bdci.2:
  %.not4 = icmp eq i64 %bdci.0, 0
  br i1 %.not4, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph, %bdci.2
  %.07 = phi i64 [ %bdch8.bdci.16, %.lr.ph ], [ %bdci.0, %bdci.2 ]
  %.016 = phi i64 [ %bdch8..1, %.lr.ph ], [ 0, %bdci.2 ]
  %.025 = phi i64 [ %bdch8..13, %.lr.ph ], [ 1, %bdci.2 ]
  %bdci.3 = and i64 %.025, 1
  %bdci.4 = icmp eq i64 %bdci.3, 0
  %bdci.6 = lshr i64 %.025, 1
  %bdci.7 = lshr i64 %.016, 1
  %bdci.9 = xor i64 %.025, %bdci.1
  %bdci.10 = lshr i64 %bdci.9, 1
  %bdci.11 = and i64 %.025, %bdci.1
  %bdci.12 = add i64 %bdci.10, %bdci.11
  %bdci.13 = lshr i64 %.016, 1
  %bdci.14 = add i64 %bdci.13, %bdci.0
  %.13 = select i1 %bdci.4, i64 %bdci.6, i64 %bdci.12
  %.1 = select i1 %bdci.4, i64 %bdci.7, i64 %bdci.14
  %bdci.16 = lshr i64 %.07, 1
  %.not = icmp eq i64 %bdci.16, 0
  %bdcp2.bdci.3 = and i64 %.13, 1
  %bdcp2.bdci.4 = icmp eq i64 %bdcp2.bdci.3, 0
  %bdcp2.bdci.6 = lshr i64 %.13, 1
  %bdcp2.bdci.7 = lshr i64 %.1, 1
  %bdcp2.bdci.9 = xor i64 %.13, %bdci.1
  %bdcp2.bdci.10 = lshr i64 %bdcp2.bdci.9, 1
  %bdcp2.bdci.11 = and i64 %.13, %bdci.1
  %bdcp2.bdci.12 = add i64 %bdcp2.bdci.10, %bdcp2.bdci.11
  %bdcp2.bdci.13 = lshr i64 %.1, 1
  %bdcp2.bdci.14 = add i64 %bdcp2.bdci.13, %bdci.0
  %bdcp2..13 = select i1 %bdcp2.bdci.4, i64 %bdcp2.bdci.6, i64 %bdcp2.bdci.12
  %bdcp2..1 = select i1 %bdcp2.bdci.4, i64 %bdcp2.bdci.7, i64 %bdcp2.bdci.14
  %bdcp2.bdci.16 = lshr i64 %bdci.16, 1
  %bdcp2..not = icmp eq i64 %bdcp2.bdci.16, 0
  %bdch2..13 = select i1 %.not, i64 %.13, i64 %bdcp2..13
  %bdch2..1 = select i1 %.not, i64 %.1, i64 %bdcp2..1
  %bdch2.bdci.16 = select i1 %.not, i64 %bdci.16, i64 %bdcp2.bdci.16
  %bdcg2..lr.ph = select i1 %.not, i1 true, i1 %bdcp2..not
  %bdcp3.bdci.3 = and i64 %bdcp2..13, 1
  %bdcp3.bdci.4 = icmp eq i64 %bdcp3.bdci.3, 0
  %bdcp3.bdci.6 = lshr i64 %bdcp2..13, 1
  %bdcp3.bdci.7 = lshr i64 %bdcp2..1, 1
  %bdcp3.bdci.9 = xor i64 %bdcp2..13, %bdci.1
  %bdcp3.bdci.10 = lshr i64 %bdcp3.bdci.9, 1
  %bdcp3.bdci.11 = and i64 %bdcp2..13, %bdci.1
  %bdcp3.bdci.12 = add i64 %bdcp3.bdci.10, %bdcp3.bdci.11
  %bdcp3.bdci.13 = lshr i64 %bdcp2..1, 1
  %bdcp3.bdci.14 = add i64 %bdcp3.bdci.13, %bdci.0
  %bdcp3..13 = select i1 %bdcp3.bdci.4, i64 %bdcp3.bdci.6, i64 %bdcp3.bdci.12
  %bdcp3..1 = select i1 %bdcp3.bdci.4, i64 %bdcp3.bdci.7, i64 %bdcp3.bdci.14
  %bdcp3.bdci.16 = lshr i64 %bdcp2.bdci.16, 1
  %bdcp3..not = icmp eq i64 %bdcp3.bdci.16, 0
  %bdch3..13 = select i1 %bdcg2..lr.ph, i64 %bdch2..13, i64 %bdcp3..13
  %bdch3..1 = select i1 %bdcg2..lr.ph, i64 %bdch2..1, i64 %bdcp3..1
  %bdch3.bdci.16 = select i1 %bdcg2..lr.ph, i64 %bdch2.bdci.16, i64 %bdcp3.bdci.16
  %bdcg3..lr.ph = select i1 %bdcg2..lr.ph, i1 true, i1 %bdcp3..not
  %bdcp4.bdci.3 = and i64 %bdcp3..13, 1
  %bdcp4.bdci.4 = icmp eq i64 %bdcp4.bdci.3, 0
  %bdcp4.bdci.6 = lshr i64 %bdcp3..13, 1
  %bdcp4.bdci.7 = lshr i64 %bdcp3..1, 1
  %bdcp4.bdci.9 = xor i64 %bdcp3..13, %bdci.1
  %bdcp4.bdci.10 = lshr i64 %bdcp4.bdci.9, 1
  %bdcp4.bdci.11 = and i64 %bdcp3..13, %bdci.1
  %bdcp4.bdci.12 = add i64 %bdcp4.bdci.10, %bdcp4.bdci.11
  %bdcp4.bdci.13 = lshr i64 %bdcp3..1, 1
  %bdcp4.bdci.14 = add i64 %bdcp4.bdci.13, %bdci.0
  %bdcp4..13 = select i1 %bdcp4.bdci.4, i64 %bdcp4.bdci.6, i64 %bdcp4.bdci.12
  %bdcp4..1 = select i1 %bdcp4.bdci.4, i64 %bdcp4.bdci.7, i64 %bdcp4.bdci.14
  %bdcp4.bdci.16 = lshr i64 %bdcp3.bdci.16, 1
  %bdcp4..not = icmp eq i64 %bdcp4.bdci.16, 0
  %bdch4..13 = select i1 %bdcg3..lr.ph, i64 %bdch3..13, i64 %bdcp4..13
  %bdch4..1 = select i1 %bdcg3..lr.ph, i64 %bdch3..1, i64 %bdcp4..1
  %bdch4.bdci.16 = select i1 %bdcg3..lr.ph, i64 %bdch3.bdci.16, i64 %bdcp4.bdci.16
  %bdcg4..lr.ph = select i1 %bdcg3..lr.ph, i1 true, i1 %bdcp4..not
  %bdcp5.bdci.3 = and i64 %bdcp4..13, 1
  %bdcp5.bdci.4 = icmp eq i64 %bdcp5.bdci.3, 0
  %bdcp5.bdci.6 = lshr i64 %bdcp4..13, 1
  %bdcp5.bdci.7 = lshr i64 %bdcp4..1, 1
  %bdcp5.bdci.9 = xor i64 %bdcp4..13, %bdci.1
  %bdcp5.bdci.10 = lshr i64 %bdcp5.bdci.9, 1
  %bdcp5.bdci.11 = and i64 %bdcp4..13, %bdci.1
  %bdcp5.bdci.12 = add i64 %bdcp5.bdci.10, %bdcp5.bdci.11
  %bdcp5.bdci.13 = lshr i64 %bdcp4..1, 1
  %bdcp5.bdci.14 = add i64 %bdcp5.bdci.13, %bdci.0
  %bdcp5..13 = select i1 %bdcp5.bdci.4, i64 %bdcp5.bdci.6, i64 %bdcp5.bdci.12
  %bdcp5..1 = select i1 %bdcp5.bdci.4, i64 %bdcp5.bdci.7, i64 %bdcp5.bdci.14
  %bdcp5.bdci.16 = lshr i64 %bdcp4.bdci.16, 1
  %bdcp5..not = icmp eq i64 %bdcp5.bdci.16, 0
  %bdch5..13 = select i1 %bdcg4..lr.ph, i64 %bdch4..13, i64 %bdcp5..13
  %bdch5..1 = select i1 %bdcg4..lr.ph, i64 %bdch4..1, i64 %bdcp5..1
  %bdch5.bdci.16 = select i1 %bdcg4..lr.ph, i64 %bdch4.bdci.16, i64 %bdcp5.bdci.16
  %bdcg5..lr.ph = select i1 %bdcg4..lr.ph, i1 true, i1 %bdcp5..not
  %bdcp6.bdci.3 = and i64 %bdcp5..13, 1
  %bdcp6.bdci.4 = icmp eq i64 %bdcp6.bdci.3, 0
  %bdcp6.bdci.6 = lshr i64 %bdcp5..13, 1
  %bdcp6.bdci.7 = lshr i64 %bdcp5..1, 1
  %bdcp6.bdci.9 = xor i64 %bdcp5..13, %bdci.1
  %bdcp6.bdci.10 = lshr i64 %bdcp6.bdci.9, 1
  %bdcp6.bdci.11 = and i64 %bdcp5..13, %bdci.1
  %bdcp6.bdci.12 = add i64 %bdcp6.bdci.10, %bdcp6.bdci.11
  %bdcp6.bdci.13 = lshr i64 %bdcp5..1, 1
  %bdcp6.bdci.14 = add i64 %bdcp6.bdci.13, %bdci.0
  %bdcp6..13 = select i1 %bdcp6.bdci.4, i64 %bdcp6.bdci.6, i64 %bdcp6.bdci.12
  %bdcp6..1 = select i1 %bdcp6.bdci.4, i64 %bdcp6.bdci.7, i64 %bdcp6.bdci.14
  %bdcp6.bdci.16 = lshr i64 %bdcp5.bdci.16, 1
  %bdcp6..not = icmp eq i64 %bdcp6.bdci.16, 0
  %bdch6..13 = select i1 %bdcg5..lr.ph, i64 %bdch5..13, i64 %bdcp6..13
  %bdch6..1 = select i1 %bdcg5..lr.ph, i64 %bdch5..1, i64 %bdcp6..1
  %bdch6.bdci.16 = select i1 %bdcg5..lr.ph, i64 %bdch5.bdci.16, i64 %bdcp6.bdci.16
  %bdcg6..lr.ph = select i1 %bdcg5..lr.ph, i1 true, i1 %bdcp6..not
  %bdcp7.bdci.3 = and i64 %bdcp6..13, 1
  %bdcp7.bdci.4 = icmp eq i64 %bdcp7.bdci.3, 0
  %bdcp7.bdci.6 = lshr i64 %bdcp6..13, 1
  %bdcp7.bdci.7 = lshr i64 %bdcp6..1, 1
  %bdcp7.bdci.9 = xor i64 %bdcp6..13, %bdci.1
  %bdcp7.bdci.10 = lshr i64 %bdcp7.bdci.9, 1
  %bdcp7.bdci.11 = and i64 %bdcp6..13, %bdci.1
  %bdcp7.bdci.12 = add i64 %bdcp7.bdci.10, %bdcp7.bdci.11
  %bdcp7.bdci.13 = lshr i64 %bdcp6..1, 1
  %bdcp7.bdci.14 = add i64 %bdcp7.bdci.13, %bdci.0
  %bdcp7..13 = select i1 %bdcp7.bdci.4, i64 %bdcp7.bdci.6, i64 %bdcp7.bdci.12
  %bdcp7..1 = select i1 %bdcp7.bdci.4, i64 %bdcp7.bdci.7, i64 %bdcp7.bdci.14
  %bdcp7.bdci.16 = lshr i64 %bdcp6.bdci.16, 1
  %bdcp7..not = icmp eq i64 %bdcp7.bdci.16, 0
  %bdch7..13 = select i1 %bdcg6..lr.ph, i64 %bdch6..13, i64 %bdcp7..13
  %bdch7..1 = select i1 %bdcg6..lr.ph, i64 %bdch6..1, i64 %bdcp7..1
  %bdch7.bdci.16 = select i1 %bdcg6..lr.ph, i64 %bdch6.bdci.16, i64 %bdcp7.bdci.16
  %bdcg7..lr.ph = select i1 %bdcg6..lr.ph, i1 true, i1 %bdcp7..not
  %bdcp8.bdci.3 = and i64 %bdcp7..13, 1
  %bdcp8.bdci.4 = icmp eq i64 %bdcp8.bdci.3, 0
  %bdcp8.bdci.6 = lshr i64 %bdcp7..13, 1
  %bdcp8.bdci.7 = lshr i64 %bdcp7..1, 1
  %bdcp8.bdci.9 = xor i64 %bdcp7..13, %bdci.1
  %bdcp8.bdci.10 = lshr i64 %bdcp8.bdci.9, 1
  %bdcp8.bdci.11 = and i64 %bdcp7..13, %bdci.1
  %bdcp8.bdci.12 = add i64 %bdcp8.bdci.10, %bdcp8.bdci.11
  %bdcp8.bdci.13 = lshr i64 %bdcp7..1, 1
  %bdcp8.bdci.14 = add i64 %bdcp8.bdci.13, %bdci.0
  %bdcp8..13 = select i1 %bdcp8.bdci.4, i64 %bdcp8.bdci.6, i64 %bdcp8.bdci.12
  %bdcp8..1 = select i1 %bdcp8.bdci.4, i64 %bdcp8.bdci.7, i64 %bdcp8.bdci.14
  %bdcp8.bdci.16 = lshr i64 %bdcp7.bdci.16, 1
  %bdcp8..not = icmp eq i64 %bdcp8.bdci.16, 0
  %bdch8..13 = select i1 %bdcg7..lr.ph, i64 %bdch7..13, i64 %bdcp8..13
  %bdch8..1 = select i1 %bdcg7..lr.ph, i64 %bdch7..1, i64 %bdcp8..1
  %bdch8.bdci.16 = select i1 %bdcg7..lr.ph, i64 %bdch7.bdci.16, i64 %bdcp8.bdci.16
  %bdcg8..lr.ph = select i1 %bdcg7..lr.ph, i1 true, i1 %bdcp8..not
  br i1 %bdcg8..lr.ph, label %._crit_edge, label %.lr.ph, !llvm.loop !6

._crit_edge:                                      ; preds = %.lr.ph, %bdci.2
  %.02.lcssa = phi i64 [ 1, %bdci.2 ], [ %bdch8..13, %.lr.ph ]
  %.01.lcssa = phi i64 [ 0, %bdci.2 ], [ %bdch8..1, %.lr.ph ]
  %bdci.17 = xor i64 %.02.lcssa, %.01.lcssa
  %bdci.18 = lshr i64 %bdci.17, 32
  %bdci.19 = xor i64 %.01.lcssa, %bdci.18
  %bdci.20 = xor i64 %bdci.19, %.02.lcssa
  %bdci.21 = trunc i64 %bdci.20 to i32
  ret i32 %bdci.21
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
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
