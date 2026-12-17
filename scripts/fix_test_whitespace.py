#!/usr/bin/env python3

from pathlib import Path
import sys

target = Path("tests/run_tests.py")

if not target.exists():
    sys.exit(f"ERROR: 找不到 {target}")

source = target.read_text()

old = 'assert "- %sum = add i32 %x, 1" in operand, operand'

new = '''assert any(
    line.startswith("-") and
    line[1:].strip() == "%sum = add i32 %x, 1"
    for line in operand.splitlines()
), operand

assert any(
    line.startswith("+") and
    line[1:].strip() == "%sum = add i32 %x, 2"
    for line in operand.splitlines()
), operand'''

if old in source:
    backup = target.with_suffix(".py.bak")
    if not backup.exists():
        backup.write_text(source)

    source = source.replace(old, new, 1)
    target.write_text(source)
    print("[OK] 已修复空格敏感断言")
elif new in source:
    print("[SKIP] 修复已经应用")
else:
    sys.exit(
        "[ERROR] 未找到预期断言，请检查 tests/run_tests.py，"
        "没有修改文件。"
    )

print("[OK] 测试脚本更新完成")
