define i32 @f(i32 %x, i1 %c) {
entry:
  %a = add i32 %x, %x
  ret i32 %a
}
