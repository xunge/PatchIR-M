# Matching strategy

## Function matching

The first implementation matches definitions by exact function symbol. A missing symbol on one side is an add/delete. This is deliberately conservative; function similarity matching can be added after an independent benchmark exists.

## Basic-block matching

Each block is represented by a small feature vector: terminator opcode, opcode histogram, instruction count, PHI count, predecessor count, successor count, and original name. Candidate pairs are scored and greedily assigned one-to-one in deterministic score/index order. Names are only a weak hint and cannot dominate structural evidence.

## Instruction matching

Within each matched block, a dynamic-programming sequence alignment uses opcode-compatible substitutions and gap penalties. A matched instruction with changed operands is emitted as a `-` old line and `+` new line. Different opcodes are not substituted.

## SSA mapping

Matched instruction results and positional arguments map after-side names to before-side names. This is a local mapping, not a proof that all SSA values have a globally equivalent identity. Ambiguous values must be reviewed before treating the output as ground truth.
