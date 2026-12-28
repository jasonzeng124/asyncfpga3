define dso_local i32 @nt3(i32 noundef %bdci.0, i32 noundef %bdci.1) #0 {
bdci.2:
  %bdci.3 = icmp sgt i32 %bdci.0, %bdci.1
  %bdci.5 = xor i32 %bdci.0, %bdci.1
  %bdci.6 = icmp sgt i32 %bdci.0, 0
  %.03 = select i1 %bdci.6, i32 1, i32 %bdci.0
  %.01 = select i1 %bdci.6, i32 2, i32 %bdci.1
  %.0 = select i1 %bdci.6, i32 3, i32 %bdci.5
  %bdci.7 = mul nsw i32 %.03, %.01
  %bdci.8 = add nsw i32 %bdci.7, %.0
  %bdci.10 = select i1 %bdci.3, i32 %bdci.8, i32 37
  ret i32 %bdci.10
}
