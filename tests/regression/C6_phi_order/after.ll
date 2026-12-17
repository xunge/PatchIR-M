define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %left, label %right
left:
  br label %join
right:
  br label %join
join:
  %p = phi i32 [ 2, %right ], [ %x, %left ]
  ret i32 %p
}
