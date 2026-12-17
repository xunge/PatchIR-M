# PatchIR-M v1.0.0

PatchIR-M is a standalone LLVM 18 based, dual-Module diff prototype. It parses a complete `before.ll` and `after.ll`, analyzes both independently, matches functions/basic blocks/instructions, and emits a compact LLVM-like diff using only `FUNC`, `@@ bbN`, `+`, and `-` for function-body edits.

> PatchIR-M output is intentionally **not valid LLVM IR**. It is a training-oriented, compact diff notation. The input files must be valid LLVM IR accepted by LLVM 18.

## Design goals

- Two complete LLVM IR Modules are the input.
- LLVM 18 New Pass Manager is used for per-Module snapshot analysis.
- Dual-Module matching is performed by the driver, not by pretending a ModulePass receives two Modules.
- Basic-block identifiers are assigned as `bb0`, `bb1`, ... from the before-side order; matched after blocks inherit those identifiers. New after blocks receive new identifiers.
- Matching uses structural evidence (terminator, opcode multiset, block size, PHI count, predecessor/successor degree); original block names are only a weak tie-break hint.
- Instructions are aligned within matched blocks. Same-opcode instructions can be treated as modifications; opcode changes become delete/add.
- A safe, single-use pure expression may be inlined into its user when it is shorter than the standalone producer. Loads, stores, calls, atomics, PHIs, and terminators are never inlined.
- Debug location attachments are omitted from emitted instruction text; other metadata is retained.
- No legacy PatchIR code, schemas, event models, or Ground Truth are required.

## Requirements

- LLVM 18 development package (18.1.x recommended)
- `llvm-config-18`, `clang++`/`g++`, CMake >= 3.20, Ninja
- C++17

This source package was generated in an environment without LLVM 18 development headers/libraries. Therefore, compilation and LLVM integration tests have **not** been executed here. Build and test it in the target LLVM 18 environment before using it for research or training.

## Build

```bash
cmake -S . -B build -G Ninja \
  -DLLVM_DIR="$(llvm-config-18 --cmakedir)" \
  -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
ctest --test-dir build --output-on-failure
```

The executable is `build/patchir-m`; the pass plugin is `build/libPatchIRPass.so`.

## Usage

```bash
build/patchir-m diff \
  --before before.ll \
  --after after.ll \
  --output result.patchir \
  --statistics
```

Select one function:

```bash
build/patchir-m diff --before before.ll --after after.ll --function parse_string
```

Disable expression inlining:

```bash
build/patchir-m diff --before before.ll --after after.ll --no-inline
```

JSON wrapper:

```bash
build/patchir-m diff --before before.ll --after after.ll --format json
```

## Pass plugin

The plugin exposes `patchir-snapshot`, which prints a Module summary through the New Pass Manager:

```bash
opt-18 \
  -load-pass-plugin build/libPatchIRPass.so \
  -passes=patchir-snapshot \
  before.ll -disable-output
```

This plugin is an analysis/snapshot entry point. The two-Module comparison remains in `patchir-m` because a normal LLVM ModulePass is invoked on one Module at a time.

## Output example

For the `operand_change` fixture:

```text
FUNC @calc
@@ bb0
- %sum = add i32 %x, 1
+ %sum = add i32 %x, 2
```

For an added one-use GEP consumed by a changed compare, the serializer can inline the GEP:

```text
+ %v13 = icmp ult ptr %v11, gep inbounds i8(%v12, i64 -1)
```

This is compact PatchIR syntax, not parseable LLVM syntax.

## Current limitations (read before interpreting results)

This is a complete first-pass end-to-end implementation, but it is not yet a research-validated matcher:

1. Function matching is exact-name based. Function renames are represented as delete/add.
2. Basic-block matching is greedy one-to-one structural matching, not a globally optimal assignment algorithm. Difficult split/merge cases may be represented as whole-block additions/deletions.
3. Instruction alignment is local to matched blocks. Cross-block move matching is not yet implemented; moved instructions may appear as delete/add.
4. SSA correspondence is established for locally matched result-producing instructions and positional arguments. It is not a full graph-isomorphism solution.
5. `--context N` emits up to N unchanged neighboring instructions around edits; the default is 0.
6. Module-level output currently covers named struct types and global variables; aliases, comdats, metadata-only changes, and all function attribute changes are not fully modeled.
7. There is no claim of L3 lossless Module reconstruction. Compact expression inlining is intentionally descriptive.
8. Matching scores and compression heuristics need calibration against independently annotated real samples.

Do not interpret a smaller diff as evidence of better semantic accuracy. Use independent Ground Truth, edit-coverage auditing, and manual review before training.

## Tests

```bash
python3 tests/run_tests.py build/patchir-m tests/fixtures
```

The integration tests cover unchanged functions, operand modification, branch target changes, and deterministic output. Extend the fixtures before claiming support for PHI, loops, split/merge, memory, and complex control-flow cases.
