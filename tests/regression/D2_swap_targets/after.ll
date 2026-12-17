define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %right, label %left
left:
  br label %join
right:
  br label %join
join:
  %p = phi i32 [ %x, %left ], [ 2, %right ]
  ret i32 %p
}
