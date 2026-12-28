@g = global [8 x i32] zeroinitializer

define ptr @ce(i32 %n, ptr %a, i32 %x) {
entry:
  br label %H

H:
  %i = phi i32 [ 0, %entry ], [ %in, %T ]
  %p = getelementptr inbounds i32, ptr %a, i32 %i
  %v = load i32, ptr %p, align 4
  %f = icmp eq i32 %v, %x
  br i1 %f, label %E, label %T

T:
  %in = add nsw i32 %i, 1
  %c = icmp slt i32 %in, %n
  br i1 %c, label %H, label %E

E:
  %r = phi ptr [ getelementptr inbounds ([8 x i32], ptr @g, i64 0, i64 3), %H ], [ @g, %T ]
  ret ptr %r
}
