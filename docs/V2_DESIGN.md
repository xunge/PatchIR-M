# PatchIR-M v2 matching and serialization

Implementation is local C++17 / LLVM 18; no external solver or tokenizer is required.

## Identity pipeline

1. Verify both original Modules. Clone both so inputs are never renamed or reordered. Strip debug info and DIAssignID, retain other metadata.
2. Pair unique private constant initializers by value/type, resolve name permutations with temporary names. Compute target-function global initializer dependency closure; include referenced type layouts and called-function declaration ABI/attributes without including unrelated function bodies.
3. Match arguments using compatible names, direct uses, unchanged-signature position, then bounded def-use neighborhoods through stack spills. Ambiguous inserted same-type parameters can remain unmatched. Anchor uniquely identified argument spill slots.
4. Match entry blocks and unique instruction-content anchors, then surviving names with content evidence. On remaining candidates, use opcode/type/constant content, matched CFG neighbors, successor position, loop depth and dominator consistency; solve a padded maximum-weight assignment with Hungarian algorithm. Reject row/column ties rather than inherit an arbitrary block ID.
5. Match instructions function-wide, including different blocks. Partition by typed opcode/constant structure and four rounds of operand/user neighborhoods with exact string interning (not hash equality). Propagate unique mapped-operand identities. Linear equal-length block alignment accepts exact identities or pure computations whose SSA inputs all agree and at most one literal changed. Remaining small candidate groups use unique mutual best typed operand evidence; a unique local role may change operands. PHIs use paired incoming predecessors and values, with type compatibility mandatory.
6. Keep cross-block membership relations as diagnostic region evidence. A block's PatchIR label is still one-to-one for readable bbN output, while instruction membership can span multiple blocks (split/merge). No custom movement-event output is introduced.
7. Rename all After Values temporarily, then assign paired Before names and collision-free new names. Rename BBs to bbN, sort PHI pairs by canonical predecessor, verify canonical functions. LLVM performs the actual Value serialization; no SSA rename strings are searched and replaced.
8. Serialize instructions using a shared `ModuleSlotTracker`, the same numbering universe used for module metadata definitions. Expand metadata/attribute references by contents using a quote-aware single-pass scanner; cyclic metadata uses relative `!cycleN` backreferences. Meaningful TBAA/range/prof/loop/attributes remain visible. Metadata content is not dropped just to make tests pass.
9. Compare canonical instruction text. Pure placement changes are omitted. Memory/call placement across blocks and relative effect-order inversions produce +/- even when instruction text is identical. Changed parameter order with unchanged function type is explicit. Deletions, additions and modified pairs remain ordinary LLVM-like +/- lines.
10. Optional `--inline` runs after identities are fixed. It only compacts added, pure, single-use same-block producers, preserving the full LLVM-printed opcode/flags/operands in parenthesized expressions. Default is off. Depth and size limits are deterministic; size is a character heuristic, not a model token guarantee.

## Diagnostics

`--diagnostics pairs.json` includes original function-local bN:iN identities (debug intrinsics have been stripped), argument indices, paired/unmatched entries, block membership, matching reason, score, ordinal confidence, type compatibility, and operand agreement/conflict/unknown counts. PHI diagnostics compare value/predecessor pairs rather than textual incoming order. Confidence is a heuristic category, not an estimated probability. Operand conflicts may describe a legitimate modification; they are not automatically proof of an erroneous pair.

`tests/matching_truth.json` is independently authored complete instruction pairing truth for 15 synthetic cases. `tests/evaluate_matching.py` computes TP/FP/FN, precision and recall. Other cases remain NA; real cases are not silently treated as ground truth.

## Limits

Matching is still conservative and heuristic, not a proof of program equivalence or source-edit causality. Compiler optimization can genuinely change IR; no source attribution is inferred from IR alone. CFG assignments do not solve full graph isomorphism. Cross-block matches do not prove arbitrary code motion legal. Unmatched same-type symmetric candidates can produce extra +/- output. Parameter mapping with indistinguishable roles remains ambiguous. Memory alias analysis is not used: reordered effects are conservatively emitted even if provably independent in another analysis.

The large-instruction tests cover single blocks, not thousands of blocks. Dense block assignment is cubic; candidate refinement has bounded rounds and skips large ambiguous modification buckets instead of quadratic instruction DP. Metadata expansion can grow on highly shared graphs. General interprocedural body changes, function renaming, and graph-wide type-name normalization are outside this implementation.
