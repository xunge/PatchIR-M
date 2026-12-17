#!/usr/bin/env python3
"""Generate source/PatchIR v2 comparisons from frozen real cases."""
import argparse
import csv
import hashlib
import json
from pathlib import Path
import subprocess
import sys

from show_jsonl_examples import fence

ROOT = Path(__file__).resolve().parents[1]


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--bin', default=str(ROOT / 'build/patchir-m'))
    p.add_argument('--manifest', default=str(ROOT / 'tests/real_cases/manifest.json'))
    p.add_argument('--count', type=int, default=20)
    p.add_argument('--output', default=str(ROOT / 'artifacts/v2_examples.md'))
    p.add_argument('--opt', default='opt-18')
    p.add_argument('--timeout', type=float, default=120)
    args = p.parse_args()
    if args.count <= 0 or args.timeout <= 0:
        p.error('--count and --timeout must be positive')
    binary = Path(args.bin).expanduser().resolve()
    manifest = Path(args.manifest).expanduser().resolve()
    output = Path(args.output).expanduser().resolve()
    version = subprocess.run([str(binary), '--help'], capture_output=True,
                             text=True, timeout=args.timeout, check=True)
    if 'v2.' not in version.stdout:
        p.error('指定的二进制未标识为 v2，请先构建当前项目')
    records = json.loads(manifest.read_text())[:args.count]
    if not records:
        p.error('manifest 没有实例')
    data = output.parent / (output.stem + '_data')
    data.mkdir(parents=True, exist_ok=True)
    sections = []
    rows = []
    verified = set()
    for record in records:
        index = record['index']
        case = data / f'{index:02d}'
        case.mkdir(exist_ok=True)
        patch, stats, error = '', '', ''
        command = []
        try:
            paths = []
            for side in ('before', 'after'):
                path = manifest.parent / record['module_ir_' + side]
                digest = hashlib.sha256(path.read_bytes()).hexdigest()
                if digest != record['sha256_' + side]:
                    raise ValueError(f'{side} Module SHA-256 不一致：{path}')
                if path not in verified:
                    check = subprocess.run(
                        [args.opt, '-passes=verify', '-disable-output', str(path)],
                        text=True, capture_output=True, timeout=args.timeout)
                    if check.returncode:
                        raise ValueError(check.stderr)
                    verified.add(path)
                paths.append(path)
            command = [str(binary), 'diff', '--before', str(paths[0]),
                       '--after', str(paths[1]), '--function', record['function_name'],
                       '--no-inline', '--statistics', '--diagnostics', str(case / 'pairs.json')]
            result = subprocess.run(command, capture_output=True, text=True, timeout=args.timeout)
            stats = result.stderr
            if result.returncode:
                raise ValueError(f'patchir-m 返回 {result.returncode}\n{result.stderr}')
            patch = result.stdout
        except (OSError, ValueError, subprocess.TimeoutExpired) as exc:
            error = str(exc)
        status = 'ERROR' if error else 'OK'
        (case / 'source.diff').write_text(record.get('source_diff') or '')
        (case / 'diff.patchir').write_text(patch)
        (case / 'diagnostics.txt').write_text(stats + error)
        (case / 'run.json').write_text(json.dumps(
            {'sample': record, 'command': command, 'status': status, 'error': error},
            ensure_ascii=False, indent=2) + '\n')
        rows.append({'index': index, 'function': record['function_name'],
                     'optimization': record.get('optimization', ''), 'status': status,
                     'patch_lines': len(patch.splitlines()), 'error': error})
        section = [f'## {index}. {record["function_name"]}\n',
                   f'编译优化：{record.get("optimization", "未知")}；状态：{status}\n',
                   '### 源代码 diff\n', fence(record.get('source_diff') or '（空源码 Diff）', 'diff'),
                   '### v2 PatchIR diff\n',
                   fence(error, 'text') if error else fence(patch, 'diff') if patch.strip() else '（空 PatchIR Diff）\n',
                   '### 匹配统计\n', fence(stats)]
        sections.append('\n'.join(section))
        print(f'{index:02d} {record["function_name"]}: {status}', flush=True)
    with (data / 'summary.csv').open('w') as stream:
        writer = csv.DictWriter(stream, fieldnames=list(rows[0]))
        writer.writeheader()
        writer.writerows(rows)
    header = ('# v2 真实函数：源代码 diff 与 PatchIR diff\n\n'
              f'实例数：{len(rows)}。使用冻结 Module 并检查 SHA-256 与 LLVM Verifier；'
              '函数范围，关闭表达式内联。源码 diff 来自数据集原始 source_diff；'
              'PatchIR 使用当前 v2 二进制重新生成。\n\n'
              '函数范围仍包含相关全局变量、类型及被调用函数声明变化。'
              '不同编译优化的实例可能具有相同源码 diff。生成成功不等于语义配对已人工验收。\n\n')
    output.write_text(header + '\n'.join(sections))
    print(f'Markdown: {output}\n附属文件: {data}')
    return int(any(row['status'] == 'ERROR' for row in rows))


if __name__ == '__main__':
    sys.exit(main())
