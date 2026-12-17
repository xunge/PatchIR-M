from pathlib import Path

p = Path("tests/run_tests.py")
lines = p.read_text().splitlines(keepends=True)

cases = {
    'assert "- br i1 %cond, label %bb1, label %bb2" in branch, branch':
    '''assert any(
    line.startswith("-") and
    line[1:].strip() == "br i1 %cond, label %bb1, label %bb2"
    for line in branch.splitlines()
), branch''',

    'assert "+ br i1 %cond, label %bb2, label %bb1" in branch, branch':
    '''assert any(
    line.startswith("+") and
    line[1:].strip() == "br i1 %cond, label %bb2, label %bb1"
    for line in branch.splitlines()
), branch'''
}

new_lines = []
fixed = 0

for line in lines:
    stripped = line.strip()
    if stripped in cases:
        indent = line[:len(line) - len(line.lstrip())]
        replacement = cases[stripped]
        new_lines.append(
            "\n".join(indent + x for x in replacement.splitlines()) + "\n"
        )
        fixed += 1
    else:
        new_lines.append(line)

if fixed == 0:
    if any(
        'line[1:].strip() == "br i1 %cond' in line
        for line in lines
    ):
        print("[SKIP] Branch 断言已经修复")
    else:
        raise SystemExit("[ERROR] 没找到预期的 Branch 断言")
else:
    p.write_text("".join(new_lines))
    print(f"[OK] 修复 {fixed} 条 Branch 断言")

