define i32 @f(i32 %x, i1 %c) {
entry:
  br i1 %c, label %n20, label %n30
n20:
  br label %n40
n30:
  br label %n40
n40:
  %p = phi i32 [ %x, %n20 ], [ 2, %n30 ]
  ret i32 %p
}
