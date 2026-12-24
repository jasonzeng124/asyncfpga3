; ModuleID = 'build/frontend/test_memory_10/comp/clang.opt.ll'
source_filename = "build/frontend/test_memory_10/comp/test_memory_10.c"

; Function Attrs: nounwind uwtable
define dso_local void @test_memory_10(ptr noundef %0, i32 noundef %1) #0 {
  %3 = add nsw i32 %1, -1
  %4 = icmp slt i32 0, %3
  br i1 %4, label %.lr.ph, label %._crit_edge

.lr.ph:                                           ; preds = %.lr.ph, %2
  %.01 = phi i32 [ %16, %.lr.ph ], [ 0, %2 ]
  %5 = zext i32 %.01 to i64
  %6 = getelementptr inbounds i32, ptr %0, i64 %5
  %7 = load i32, ptr %6, align 4, !handshake.name !6
  %8 = add nuw nsw i32 %.01, 1
  %9 = zext i32 %8 to i64
  %10 = getelementptr inbounds i32, ptr %0, i64 %9
  %11 = load i32, ptr %10, align 4, !handshake.name !7
  %12 = add nsw i32 %7, %11
  %13 = add nsw i32 %12, 5
  %14 = zext i32 %.01 to i64
  %15 = getelementptr inbounds i32, ptr %0, i64 %14
  store i32 %13, ptr %15, align 4, !handshake.name !8
  %16 = add nuw nsw i32 %.01, 1
  %17 = icmp slt i32 %16, %3
  br i1 %17, label %.lr.ph, label %._crit_edge, !llvm.loop !9

._crit_edge:                                      ; preds = %.lr.ph, %2
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [4 x i32], align 16
  call void @srand(i32 noundef 13) #2
  br label %2

2:                                                ; preds = %2, %0
  %.01 = phi i32 [ 0, %0 ], [ %7, %2 ]
  %3 = call i32 @rand() #2
  %4 = srem i32 %3, 100
  %5 = zext i32 %.01 to i64
  %6 = getelementptr inbounds [4 x i32], ptr %1, i64 0, i64 %5
  store i32 %4, ptr %6, align 4, !handshake.name !11, !dep.op !12
  %7 = add nuw nsw i32 %.01, 1
  %8 = icmp ult i32 %7, 4
  br i1 %8, label %2, label %.lr.ph.i, !llvm.loop !16

.lr.ph.i:                                         ; preds = %.lr.ph.i, %2
  %.01.i = phi i32 [ %20, %.lr.ph.i ], [ 0, %2 ]
  %9 = zext i32 %.01.i to i64
  %10 = getelementptr inbounds i32, ptr %1, i64 %9
  %11 = load i32, ptr %10, align 4, !handshake.name !17
  %12 = add nuw nsw i32 %.01.i, 1
  %13 = zext i32 %12 to i64
  %14 = getelementptr inbounds i32, ptr %1, i64 %13
  %15 = load i32, ptr %14, align 4, !handshake.name !18
  %16 = add nsw i32 %11, %15
  %17 = add nsw i32 %16, 5
  %18 = zext i32 %.01.i to i64
  %19 = getelementptr inbounds i32, ptr %1, i64 %18
  store i32 %17, ptr %19, align 4, !handshake.name !19, !dep.op !20
  %20 = add nuw nsw i32 %.01.i, 1
  %21 = icmp ult i32 %.01.i, 2
  br i1 %21, label %.lr.ph.i, label %test_memory_10.exit, !llvm.loop !9

test_memory_10.exit:                              ; preds = %.lr.ph.i
  ret i32 0
}

; Function Attrs: nounwind
declare void @srand(i32 noundef) #1

; Function Attrs: nounwind
declare i32 @rand() #1

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #2 = { nounwind }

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
!8 = !{!"store2"}
!9 = distinct !{!9, !10}
!10 = !{!"llvm.loop.mustprogress"}
!11 = !{!"store3"}
!12 = !{!13, !14, !15}
!13 = !{!"load4", !"0", !"0"}
!14 = !{!"load5", !"0", !"0"}
!15 = !{!"store6", !"0", !"0"}
!16 = distinct !{!16, !10}
!17 = !{!"load4"}
!18 = !{!"load5"}
!19 = !{!"store6"}
!20 = !{!21}
!21 = !{!"store3", !"0", !"0"}
