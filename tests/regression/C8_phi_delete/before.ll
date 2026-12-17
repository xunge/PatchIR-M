define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %left, label %third
third:
  br label %join
left:
  br label %join
right:
  br label %join
join:
  %p = phi i32 [ %x, %left ], [ 2, %right ], [ 3, %third ]
  ret i32 %p
}
