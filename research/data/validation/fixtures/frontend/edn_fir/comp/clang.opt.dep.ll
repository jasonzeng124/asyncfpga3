; ModuleID = 'build/frontend/edn_fir/comp/clang.opt.ll'
source_filename = "build/frontend/edn_fir/comp/edn_fir.c"

; Function Attrs: nounwind uwtable
define dso_local void @edn_fir(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  br label %.preheader

.preheader:                                       ; preds = %28, %3
  %.025 = phi i64 [ 0, %3 ], [ %32, %28 ]
  br label %4

4:                                                ; preds = %4, %.preheader
  %.04 = phi i64 [ 0, %.preheader ], [ %25, %4 ]
  %.013 = phi i64 [ 0, %.preheader ], [ %26, %4 ]
  %5 = add nuw nsw i64 %.025, %.013
  %6 = getelementptr inbounds i16, ptr %0, i64 %5
  %7 = load i16, ptr %6, align 2, !handshake.name !6
  %8 = sext i16 %7 to i32
  %9 = getelementptr inbounds i16, ptr %1, i64 %.013
  %10 = load i16, ptr %9, align 2, !handshake.name !7
  %11 = sext i16 %10 to i32
  %12 = mul nsw i32 %8, %11
  %13 = sext i32 %12 to i64
  %14 = add nsw i64 %.04, %13
  %15 = add nuw nsw i64 %.013, 1
  %16 = add nuw nsw i64 %.025, %15
  %17 = getelementptr inbounds i16, ptr %0, i64 %16
  %18 = load i16, ptr %17, align 2, !handshake.name !8
  %19 = sext i16 %18 to i32
  %20 = getelementptr inbounds i16, ptr %1, i64 %15
  %21 = load i16, ptr %20, align 2, !handshake.name !9
  %22 = sext i16 %21 to i32
  %23 = mul nsw i32 %19, %22
  %24 = sext i32 %23 to i64
  %25 = add nsw i64 %14, %24
  %26 = add nuw nsw i64 %.013, 2
  %27 = icmp ult i64 %26, 50
  br i1 %27, label %4, label %28, !llvm.loop !10

28:                                               ; preds = %4
  %.0.lcssa = phi i64 [ %25, %4 ]
  %29 = lshr i64 %.0.lcssa, 15
  %30 = trunc i64 %29 to i32
  %31 = getelementptr inbounds i32, ptr %2, i64 %.025
  store i32 %30, ptr %31, align 4, !handshake.name !13
  %32 = add nuw nsw i64 %.025, 1
  %33 = icmp ult i64 %32, 50
  br i1 %33, label %.preheader, label %34, !llvm.loop !14

34:                                               ; preds = %28
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
edn_fir.exit:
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
!8 = !{!"load2"}
!9 = !{!"load3"}
!10 = distinct !{!10, !11, !12}
!11 = !{!"llvm.loop.mustprogress"}
!12 = !{!"llvm.loop.unroll.disable"}
!13 = !{!"store4"}
!14 = distinct !{!14, !11, !12}
