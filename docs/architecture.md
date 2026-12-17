# Architecture

## Processing model

1. Parse `before.ll` in its own `LLVMContext` and `after.ll` in another context. This prevents named type uniquing from coupling independently compiled modules.
2. Run the same `SnapshotAnalysis` on each Module. The pass reports function, declaration, block, and instruction counts. The driver additionally traverses LLVM IR objects directly to build matching candidates.
3. Match functions by exact symbol name.
4. Match blocks using terminator opcode, opcode histogram overlap, size, PHI count, predecessor/successor degree, and a weak name hint.
5. Match instructions within matched blocks with a weighted sequence alignment. Opcode equality is required for substitution; otherwise the instructions are additions/deletions.
6. Build an after-to-before SSA spelling map from matched instructions and positional arguments.
7. Inline selected single-use pure instructions into changed/added users.
8. Emit the minimal textual edits grouped by stable before-side block IDs.

## Stable block IDs

Before blocks receive `bb0..bbN` in source order. Matched after blocks inherit the before ID. New after blocks receive IDs starting at `N`. This avoids renumbering every branch and PHI operand when physical block order changes.

## Conservative behavior

The matcher does not force a substitution across opcode changes. It prefers explicit delete/add over an unsupported semantic claim. The current implementation does not claim to solve every CFG split/merge or cross-block movement case.
