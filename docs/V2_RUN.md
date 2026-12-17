# Run v2

```bash
cmake -S . -B build -G Ninja -DLLVM_DIR=/usr/lib/llvm-18/lib/cmake/llvm
cmake --build build -j4
ctest --test-dir build --output-on-failure
python3 tests/run_regression.py --timeout 60
python3 scripts/evaluate_v2.py
python3 scripts/benchmark_v2.py --repeats 3
```

The legacy strict oracle runner intentionally returns nonzero for remaining textual contract failures. It never updates expected.patchir. New correctness tests and ground-truth accuracy are separate CTest targets.

```bash
build/patchir-m diff --before before.ll --after after.ll \
  --function target --diagnostics pairs.json --statistics
python3 scripts/show_jsonl_examples.py --scope function
```

Example generation defaults to function scope with referenced global/type/declaration dependencies. It uses original source_diff, not a regenerated normalized-source diff. Frozen real input copies in tests/real_cases are SHA-256 checked by evaluate_v2.py; regeneration from the external JSONL is explicit via scripts/freeze_real_cases.py.

```bash
opt-18 -load-pass-plugin ./build/libPatchIRPass.so \
  '-passes=patchir-diff</absolute/before.ll;function=target;output=/tmp/result.patchir>' \
  -disable-output after.ll
```

The current Module supplied to opt is After. Before is independently parsed. Output defaults to stderr if output= is omitted. Paths containing pipeline delimiters `;`, `<`, `>`, `,` are not supported by this pipeline parameter syntax. CLI and plugin both default to no inlining. Snapshot remains available as patchir-snapshot. Shared LLVM linkage is required to avoid duplicate command-line option registration.

Token statistics currently use explicitly labelled lexical-regex-v1 tokens, not an LLM tokenizer. Use a tokenizer matching the eventual training model before drawing model token-cost conclusions.
