; ModuleID = 'build/frontend/crc32buf/comp/clang.opt.ll'
source_filename = "build/frontend/crc32buf/comp/crc32buf.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @crc32buf(ptr noundef %0, i64 noundef %1, ptr noundef %2) #0 {
  %.not3 = icmp eq i64 %1, 0
  br i1 %.not3, label %._crit_edge, label %.lr.ph

.lr.ph:                                           ; preds = %.lr.ph, %3
  %.06 = phi i64 [ %13, %.lr.ph ], [ 0, %3 ]
  %.015 = phi i64 [ %12, %.lr.ph ], [ %1, %3 ]
  %.024 = phi i64 [ %11, %.lr.ph ], [ 4294967295, %3 ]
  %4 = getelementptr inbounds i8, ptr %0, i64 %.06
  %5 = load i8, ptr %4, align 1, !handshake.name !6
  %.02.tr = trunc i64 %.024 to i8
  %.narrow = xor i8 %5, %.02.tr
  %6 = zext i8 %.narrow to i64
  %7 = getelementptr inbounds i32, ptr %2, i64 %6
  %8 = load i32, ptr %7, align 4, !handshake.name !7
  %9 = zext i32 %8 to i64
  %10 = lshr i64 %.024, 8
  %11 = xor i64 %10, %9
  %12 = add i64 %.015, -1
  %13 = add i64 %.06, 1
  %.not = icmp eq i64 %12, 0
  br i1 %.not, label %._crit_edge, label %.lr.ph, !llvm.loop !8

._crit_edge:                                      ; preds = %.lr.ph, %3
  %.02.lcssa = phi i64 [ 4294967295, %3 ], [ %11, %.lr.ph ]
  %14 = xor i64 %.02.lcssa, -1
  %15 = lshr i64 %14, 32
  %16 = xor i64 %.02.lcssa, %15
  %17 = trunc i64 %16 to i32
  %18 = xor i32 %17, -1
  ret i32 %18
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [256 x i32], align 16
  %2 = alloca [256 x i8], align 16
  br label %.preheader4

.preheader4:                                      ; preds = %10, %0
  %.027 = phi i32 [ 0, %0 ], [ %13, %10 ]
  br label %3

3:                                                ; preds = %3, %.preheader4
  %.016 = phi i32 [ 0, %.preheader4 ], [ %8, %3 ]
  %.035 = phi i32 [ %.027, %.preheader4 ], [ %.in, %3 ]
  %4 = and i32 %.035, 1
  %.not = icmp eq i32 %4, 0
  %5 = lshr i32 %.035, 1
  %6 = xor i32 %5, -306674912
  %7 = lshr i32 %.035, 1
  %.in = select i1 %.not, i32 %7, i32 %6
  %8 = add nuw nsw i32 %.016, 1
  %9 = icmp ult i32 %8, 8
  br i1 %9, label %3, label %10, !llvm.loop !10

10:                                               ; preds = %3
  %.03.lcssa = phi i32 [ %.in, %3 ]
  %11 = zext i32 %.027 to i64
  %12 = getelementptr inbounds [256 x i32], ptr %1, i64 0, i64 %11
  store i32 %.03.lcssa, ptr %12, align 4, !handshake.name !11
  %13 = add nuw nsw i32 %.027, 1
  %14 = icmp ult i32 %13, 256
  br i1 %14, label %.preheader4, label %.preheader, !llvm.loop !12

.preheader:                                       ; preds = %.preheader, %10
  %.08 = phi i32 [ %20, %.preheader ], [ 0, %10 ]
  %15 = trunc i32 %.08 to i8
  %16 = mul i8 %15, 7
  %17 = add i8 %16, 1
  %18 = zext i32 %.08 to i64
  %19 = getelementptr inbounds [256 x i8], ptr %2, i64 0, i64 %18
  store i8 %17, ptr %19, align 1, !handshake.name !13
  %20 = add nuw nsw i32 %.08, 1
  %21 = icmp ult i32 %20, 256
  br i1 %21, label %.preheader, label %crc32buf.exit, !llvm.loop !14

crc32buf.exit:                                    ; preds = %.preheader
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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = distinct !{!10, !9}
!11 = !{!"store2"}
!12 = distinct !{!12, !9}
!13 = !{!"store3"}
!14 = distinct !{!14, !9}
