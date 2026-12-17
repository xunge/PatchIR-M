define i32 @f(i32 %x, i1 %c) {
entry:
  %a = add i32 %x, 1
  %b = add i32 %x, 3
  %v = sub i32 %a, %b
  ret i32 %v
}
