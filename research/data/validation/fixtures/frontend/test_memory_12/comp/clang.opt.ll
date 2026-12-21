; ModuleID = '/tmp/bot/tmp/fe_unroll_2_hygneq/marked.ll'
source_filename = "build/frontend/test_memory_12/comp/test_memory_12.c"


; Function Attrs: nounwind uwtable
define dso_local void @test_memory_12(ptr noundef %0) #0 {
  store i32 0, ptr %0, align 4
  %2 = getelementptr inbounds i32, ptr %0, i64 1
  store i32 1, ptr %2, align 4
  %3 = getelementptr inbounds i32, ptr %0, i64 2
  store i32 2, ptr %3, align 4
  br label %4

4:                                                ; preds = %4, %1
  %.01 = phi i32 [ 0, %1 ], [ %6, %4 ]
  %5 = getelementptr inbounds i32, ptr %0, i64 3
  store i32 3, ptr %5, align 4
  %6 = add nuw nsw i32 %.01, 2
  %7 = icmp ult i32 %6, 4
  br i1 %7, label %4, label %8, !llvm.loop !6

8:                                                ; preds = %4
  ret void
}

; Function Attrs: nounwind uwtable
define dso_local i32 @main() #0 {
  call void @srand(i32 noundef 13) #2
  br label %1

1:                                                ; preds = %1, %0
  %.01 = phi i32 [ 0, %0 ], [ %4, %1 ]
  %2 = call i32 @rand() #2
  %3 = call i32 @rand() #2
  %4 = add nuw nsw i32 %.01, 2
  %5 = icmp ult i32 %4, 4
  br i1 %5, label %1, label %test_memory_12.exit, !llvm.loop !9

test_memory_12.exit:                              ; preds = %1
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
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.mustprogress"}
!8 = !{!"llvm.loop.unroll.disable"}
!9 = distinct !{!9, !7, !8}
