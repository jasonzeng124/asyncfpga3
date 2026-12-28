define dso_local i32 @nt1(i32 noundef %bdci.0, i32 noundef %bdci.1) #0 {
bdci.2:
  %bdci.3 = icmp sgt i32 %bdci.0, 0
  %bdci.5 = icmp sgt i32 %bdci.1, 0
  %.03 = select i1 %bdci.5, i32 400, i32 100
  %.01 = select i1 %bdci.5, i32 50, i32 20
  %.0 = select i1 %bdci.5, i32 6, i32 3
  %bdci.6 = add nuw nsw i32 %.03, %.01
  %bdci.7 = add nuw nsw i32 %bdci.6, %.0
  %bdci.9 = select i1 %bdci.3, i32 %bdci.7, i32 789
  %bdci.10 = add nsw i32 %bdci.9, %bdci.0
  ret i32 %bdci.10
}
