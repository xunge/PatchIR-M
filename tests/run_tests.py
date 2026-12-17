
def has_edit(diff, marker, instruction):
    """Match a PatchIR edit while ignoring indentation."""
    return any(
        line.startswith(marker)
        and line[1:].strip() == instruction
        for line in diff.splitlines()
    )

#!/usr/bin/env python3
import pathlib
import subprocess
import sys

BIN = pathlib.Path(sys.argv[1])
FIX = pathlib.Path(sys.argv[2])


def run(case):
    root = FIX / case
    p = subprocess.run(
        [str(BIN), "diff", "--before", str(root / "before.ll"),
         "--after", str(root / "after.ll")],
        text=True, capture_output=True, check=True)
    return p.stdout


no_change = run("no_change")
assert no_change.strip() == "", f"expected empty diff, got:\n{no_change}"

operand = run("operand_change")
assert "FUNC @calc" in operand
assert any(
    line.startswith("-") and
    line[1:].strip() == "%sum = add i32 %x, 1"
    for line in operand.splitlines()
), operand

assert any(
    line.startswith("+") and
    line[1:].strip() == "%sum = add i32 %x, 2"
    for line in operand.splitlines()
), operand
assert any(
    line.startswith("+") and
    line[1:].strip() == "%sum = add i32 %x, 2"
    for line in operand.splitlines()
), operand

branch = run("branch")
assert "FUNC @choose" in branch
assert any(
    line.startswith("-") and
    line[1:].strip() == "br i1 %cond, label %bb1, label %bb2"
    for line in branch.splitlines()
), branch
assert any(
    line.startswith("+") and
    line[1:].strip() == "br i1 %cond, label %bb2, label %bb1"
    for line in branch.splitlines()
), branch

# Determinism: identical inputs must yield byte-identical output.
first = run("operand_change")
for _ in range(20):
    assert run("operand_change") == first

print("PatchIR-M integration tests: 4 checks passed")
