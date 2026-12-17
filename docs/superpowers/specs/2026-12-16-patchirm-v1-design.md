# PatchIR-M v1 Design

## Intent

Build an independent LLVM 18 tool that accepts two complete O0 LLVM IR Modules and emits a compact LLVM-like diff for model training and analysis.

## Goals

- Separate per-Module LLVM Pass analysis from dual-Module matching.
- Use stable `bbN` identifiers and `+`/`-` edits.
- Avoid custom event IDs and verbose semantic event syntax.
- Safely inline only selected single-use pure expressions.
- Preserve explicit changes rather than hiding them to improve compression.

## Non-goals

- Output that is valid LLVM IR.
- Guaranteed reconstruction of the complete after Module.
- A claim of independently validated semantic accuracy.
- Reuse of the legacy PatchIR implementation.

## Architecture

Each input is parsed in a separate LLVMContext. The same New Pass Manager analysis runs on each Module. The driver performs function, block, and instruction matching and serializes a compact diff. A normal ModulePass is not used as a fake two-Module pass.

## Decisions

- LLVM 18.x, C++17, CMake/Ninja.
- Function matching starts with exact names.
- Block matching is structural and one-to-one.
- Instruction alignment is local to matched blocks.
- Changes use `- old` and `+ new`.
- Basic blocks use `bb0`, `bb1`, ...; no semantic names.
- Expression inlining is conservative and configurable.

## Risks

Split/merge CFGs, cross-block moves, SSA renaming, and memory dependencies require independent validation. Smaller output is not itself proof of correctness.
