; ModuleID = 'build/frontend/if_loop_3/comp/clang.opt.ll'
source_filename = "build/frontend/if_loop_3/comp/if_loop_3.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @if_loop_3(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = icmp slt i32 0, %2
  br i1 %4, label %.lr.ph, label %._crit_edge

.lr.ph:                                           ; preds = %15, %3
  %.03 = phi i32 [ %16, %15 ], [ 0, %3 ]
  %.012 = phi i32 [ %.1, %15 ], [ 1000, %3 ]
  %5 = zext i32 %.03 to i64
  %6 = getelementptr inbounds i32, ptr %0, i64 %5
  %7 = load i32, ptr %6, align 4, !handshake.name !6
  %8 = zext i32 %.03 to i64
  %9 = getelementptr inbounds i32, ptr %1, i64 %8
  %10 = load i32, ptr %9, align 4, !handshake.name !7
  %11 = sub nsw i32 %7, %10
  %12 = icmp sgt i32 %11, -1
  br i1 %12, label %13, label %15

13:                                               ; preds = %.lr.ph
  %14 = sdiv i32 %.012, %11
  br label %15

15:                                               ; preds = %13, %.lr.ph
  %.1 = phi i32 [ %14, %13 ], [ %.012, %.lr.ph ]
  %16 = add nuw nsw i32 %.03, 1
  %17 = icmp slt i32 %16, %2
  br i1 %17, label %.lr.ph, label %._crit_edge, !llvm.loop !8

._crit_edge:                                      ; preds = %15, %3
  %.01.lcssa = phi i32 [ 1000, %3 ], [ %.1, %15 ]
  ret i32 %.01.lcssa
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  %1 = alloca [100 x i32], align 16
  %2 = alloca [100 x i32], align 16
  br label %3

3:                                                ; preds = %3, %0
  %.01 = phi i32 [ 0, %0 ], [ %14, %3 ]
  %4 = call i32 @rand() #2
  %5 = srem i32 %4, 10
  %6 = zext i32 %.01 to i64
  %7 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %6
  store i32 %5, ptr %7, align 4, !handshake.name !10, !dep.op !11
  %8 = zext i32 %.01 to i64
  %9 = getelementptr inbounds [100 x i32], ptr %1, i64 0, i64 %8
  %10 = load i32, ptr %9, align 4, !handshake.name !13, !dep.op !14
  %11 = add nsw i32 %10, 1
  %12 = zext i32 %.01 to i64
  %13 = getelementptr inbounds [100 x i32], ptr %2, i64 0, i64 %12
  store i32 %11, ptr %13, align 4, !handshake.name !16
  %14 = add nuw nsw i32 %.01, 1
  %15 = icmp ult i32 %14, 100
  br i1 %15, label %3, label %if_loop_3.exit, !llvm.loop !17

if_loop_3.exit:                                   ; preds = %3
  ret i32 0
}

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
!8 = distinct !{!8, !9}
!9 = !{!"llvm.loop.mustprogress"}
!10 = !{!"store2"}
!11 = !{!12}
!12 = !{!"load3", !"0", !"0"}
!13 = !{!"load3"}
!14 = !{!15}
!15 = !{!"store2", !"0", !"0"}
!16 = !{!"store4"}
!17 = distinct !{!17, !9}
