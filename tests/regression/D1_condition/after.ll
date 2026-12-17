define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 true, label %left, label %right
left:
  br label %join
right:
  br label %join
join:
  %p = phi i32 [ %x, %left ], [ 2, %right ]
  ret i32 %p
}
