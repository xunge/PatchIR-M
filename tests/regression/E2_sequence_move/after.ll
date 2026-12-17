define i32 @f(i32 %x, i1 %c) {
entry:
  br label %tail
tail:
  %a = add i32 %x, 1
  %b = mul i32 %a, 2
  ret i32 %b
}
