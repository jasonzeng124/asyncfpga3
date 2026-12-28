; ModuleID = '/tmp/fe_predicate_1k1imtof/out.ll'
source_filename = "build/frontend/fill/comp/fill.c"


; Function Attrs: nounwind uwtable
define dso_local i32 @fill(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = icmp slt i32 0, %1
  br i1 %4, label %.lr.ph, label %._crit_edge

.lr.ph:                                           ; preds = %.lr.ph, %3
  %.07 = phi i32 [ %bdcp2.14, %.lr.ph ], [ 0, %3 ]
  %.016 = phi i32 [ %bdcp2.11, %.lr.ph ], [ 3, %3 ]
  %.025 = phi i32 [ %bdcp2.7, %.lr.ph ], [ %2, %3 ]
  %.034 = phi i32 [ %bdcp2.13, %.lr.ph ], [ 0, %3 ]
  %5 = shl i32 %.025, 5
  %6 = xor i32 %.025, %5
  %7 = add nsw i32 %6, %.07
  %8 = zext i32 %.016 to i64
  %9 = getelementptr inbounds i32, ptr %0, i64 %8
  store i32 %7, ptr %9, align 4
  %10 = add nuw nsw i32 %.016, 7
  %11 = and i32 %10, 31
  %12 = ashr i32 %7, 3
  %13 = add nsw i32 %.034, %12
  %14 = add nuw nsw i32 %.07, 1
  %15 = icmp slt i32 %14, %1
  %bdcp2.5 = shl i32 %7, 5
  %bdcp2.6 = xor i32 %7, %bdcp2.5
  %bdcp2.7 = add nsw i32 %bdcp2.6, %14
  %bdcs2.idx = select i1 %15, i32 %11, i32 %.016
  %bdcp2.8 = zext i32 %bdcs2.idx to i64
  %bdcp2.9 = getelementptr inbounds i32, ptr %0, i64 %bdcp2.8
  %bdcs2.val = select i1 %15, i32 %bdcp2.7, i32 %7
  store i32 %bdcs2.val, ptr %bdcp2.9, align 4
  %bdcp2.10 = add nuw nsw i32 %11, 7
  %bdcp2.11 = and i32 %bdcp2.10, 31
  %bdcp2.12 = ashr i32 %bdcp2.7, 3
  %bdcp2.13 = add nsw i32 %13, %bdcp2.12
  %bdcp2.14 = add nuw nsw i32 %14, 1
  %bdcp2.15 = icmp slt i32 %bdcp2.14, %1
  %bdcg2..lr.ph = select i1 %15, i1 %bdcp2.15, i1 false
  br i1 %bdcg2..lr.ph, label %.lr.ph, label %._crit_edge, !llvm.loop !6

._crit_edge:                                      ; preds = %.lr.ph, %3
  %.03.lcssa.bdcx1 = phi i32 [ 0, %3 ], [ %13, %.lr.ph ]
  %.03.lcssa.bdcx2 = phi i32 [ 0, %3 ], [ %bdcp2.13, %.lr.ph ]
  %.03.lcssa.bdcxg1 = phi i1 [ false, %3 ], [ %15, %.lr.ph ]
  %.03.lcssa = select i1 %.03.lcssa.bdcxg1, i32 %.03.lcssa.bdcx2, i32 %.03.lcssa.bdcx1
  ret i32 %.03.lcssa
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
