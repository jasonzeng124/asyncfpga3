; ModuleID = 'build/frontend/modul64/comp/clang.opt.ll'
source_filename = "build/frontend/modul64/comp/modul64.c"

; Function Attrs: nounwind uwtable
define dso_local i32 @modul64(i64 noundef %0, i64 noundef %1, i64 noundef %2) #0 {
  br label %4

4:                                                ; preds = %4, %3
  %.06 = phi i64 [ %0, %3 ], [ %.1, %4 ]
  %.015 = phi i64 [ %1, %3 ], [ %.12, %4 ]
  %.034 = phi i64 [ 1, %3 ], [ %11, %4 ]
  %5 = ashr i64 %.06, 63
  %6 = call i64 @llvm.fshl.i64(i64 %.06, i64 %.015, i64 1)
  %7 = shl i64 %.015, 1
  %8 = or i64 %6, %5
  %.not = icmp ult i64 %8, %2
  %9 = sub i64 %6, %2
  %10 = or i64 %7, 1
  %.12 = select i1 %.not, i64 %7, i64 %10
  %.1 = select i1 %.not, i64 %6, i64 %9
  %11 = add nuw nsw i64 %.034, 1
  %12 = icmp ult i64 %11, 65
  br i1 %12, label %4, label %13, !llvm.loop !6

13:                                               ; preds = %4
  %.0.lcssa = phi i64 [ %.1, %4 ]
  %14 = lshr i64 %.0.lcssa, 32
  %15 = xor i64 %.0.lcssa, %14
  %16 = trunc i64 %15 to i32
  ret i32 %16
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
modul64.exit:
  ret i32 0
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.fshl.i64(i64, i64, i64) #1

attributes #0 = { nounwind uwtable "frame-pointer"="all" "min-legal-vector-width"="0" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="x86-64" "target-features"="+cmov,+cx8,+fxsr,+mmx,+sse,+sse2,+x87" "tune-cpu"="generic" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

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
