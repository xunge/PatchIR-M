# PatchIR-M v1 Implementation Plan

> Implementation checklist for the standalone source package.

**Goal:** Deliver a buildable LLVM 18 command-line tool and New Pass Manager plugin that produce compact dual-Module PatchIR diffs.

**Architecture:** Parse each Module independently, run the same snapshot analysis, perform dual-Module matching in the driver, then serialize `FUNC`/`bbN`/`+`/`-` edits.

**Tech Stack:** C++17, LLVM 18, CMake, Ninja, Python 3 standard-library integration tests.

**Spec:** `docs/superpowers/specs/2026-12-16-patchirm-v1-design.md`

## Global Constraints

- Do not reuse legacy PatchIR code or datasets.
- Do not modify the input Modules.
- Do not claim build/test success without executing it under LLVM 18.
- Do not use locked test data for tuning.

## Tasks

- [x] Create project layout, CMake, and public interfaces.
- [x] Implement New Pass Manager snapshot analysis and plugin.
- [x] Implement dual-Module function/block/instruction matching.
- [x] Implement compact diff serialization and safe inline-expression candidates.
- [x] Add CLI, fixtures, integration test runner, and documentation.
- [ ] Build and run integration tests in an LLVM 18 development environment.
- [ ] Expand tests for PHI, memory, loops, split/merge, and cross-block movement.

## Review Focus

- LLVM 18 API compatibility and plugin loading.
- Anonymous basic block operand rewriting.
- Duplicate same-opcode instructions in one block.
- SSA value renaming and argument renaming.
- Expression inlining must not hide side effects or multi-use producers.
