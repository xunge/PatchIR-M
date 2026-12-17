define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %left, label %right
right:
  br label %join
left:
  br label %join
join:
  %p = phi i32 [ %x, %left ], [ 2, %right ]
  ret i32 %p
}
