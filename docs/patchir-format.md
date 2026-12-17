# PatchIR-M v1 format

```text
FUNC @function_name
@@ bb0
- old instruction
+ new instruction
@@ bb3
+ added instruction
```

- `FUNC` begins a changed function.
- `@@ bbN` selects a stable block identifier.
- `-` deletes the old instruction.
- `+` adds the new instruction or replacement instruction.
- A modification is represented by a `-`/`+` pair.
- Unchanged instructions are omitted by default.
- Basic block labels inside branch/PHI operands are rewritten to `%bbN`.
- The output is a compact diff language and need not pass `llvm-as`.

Expression inlining uses forms such as `gep inbounds i8(ptr, i64 -1)`. This is intentionally compact and must not be mistaken for canonical LLVM syntax.
