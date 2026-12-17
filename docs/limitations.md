# Limitations and validation requirements

PatchIR-M v1 is an initial independent implementation, not a validated replacement for the previous PatchIR toolchain.

Before using it to generate training data:

- Add independent labels for instruction pairs, edit endpoints, block correspondences, PHI relations, and memory dependencies.
- Measure precision/recall/F1 separately for each category.
- Audit all omitted and inlined instructions with a lossless edit-coverage checker.
- Add split/merge, loop, irreducible CFG, duplicate-opcode, unnamed SSA, opaque pointer, metadata, and exception-handling fixtures.
- Compare token counts with the actual target tokenizer; character length is only a heuristic.
- Never tune matching thresholds on a locked test set.

Current known gaps are documented in the top-level README.
