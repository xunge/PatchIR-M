#!/usr/bin/env python3

from pathlib import Path
import re

p = Path("tests/run_tests.py")
s = p.read_text()

# 统一的 PatchIR 编辑行匹配函数
helper = '''
def has_edit(diff, marker, instruction):
    """Match a PatchIR edit while ignoring indentation."""
    return any(
        line.startswith(marker)
        and line[1:].strip() == instruction
        for line in diff.splitlines()
    )

'''

if "def has_edit(" not in s:
    s = helper + s

# 将所有简单的 + / - 固定空格断言转换为 has_edit
pattern = re.compile(
    r'(?m)^([ \\t]*)assert "([+-]) (.*?)" in '
    r'([A-Za-z_]\\w*), \\4\\s*$'
)

def replace_assert(m):
    indent, marker, instruction, variable = m.groups()
    return (
        f'{indent}assert has_edit('
        f'{variable}, {marker!r}, {instruction!r}'
        f'), {variable}'
    )

s, count = pattern.subn(replace_assert, s)

p.write_text(s)

print(f"[OK] 转换了 {count} 条空格敏感断言")
print("[OK] has_edit() 已就绪")
print("[OK] 测试脚本更新完成")
