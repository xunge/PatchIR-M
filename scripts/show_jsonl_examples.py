#!/usr/bin/env python3
"""Render source diffs and freshly generated PatchIR for the first N JSONL rows."""
import argparse
import difflib
import itertools
import json
from pathlib import Path
import re
import subprocess
import sys
import time

ROOT = Path(__file__).resolve().parents[1]
DEFAULT = '~/projects/patchdec/runs/clang18_full_llvm_project45/batch-16/normalized/train.jsonl'


def fence(text, language='text'):
    runs = [len(m.group()) for m in re.finditer(r'`+', text)]
    marker = '`' * max(3, max(runs, default=0) + 1)
    return f'{marker}{language}\n{text.rstrip()}\n{marker}\n'


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--input', default=DEFAULT)
    parser.add_argument('--bin', default=str(ROOT / 'build/patchir-m'))
    parser.add_argument('--opt', default='opt-18')
    parser.add_argument('--count', type=int, default=20)
    parser.add_argument('--timeout', type=float, default=120)
    parser.add_argument('--output', default=str(ROOT / 'artifacts/examples_first20.md'))
    parser.add_argument('--scope', choices=['module', 'function'], default='function')
    parser.add_argument('--no-inline', action='store_true')
    args = parser.parse_args()
    if args.count <= 0 or args.timeout <= 0:
        parser.error('--count and --timeout must be positive')
    inp = Path(args.input).expanduser().resolve()
    output = Path(args.output).expanduser().resolve()
    binary = Path(args.bin).expanduser().resolve()
    output.parent.mkdir(parents=True, exist_ok=True)
    data_dir = output.parent / (output.stem + '_data')
    data_dir.mkdir(exist_ok=True)
    sections = []
    summary = []
    failures = 0
    verified = set()
    with inp.open() as stream:
        for index, line in enumerate(itertools.islice(stream, args.count), 1):
            title = f'实例 {index}'
            detail = []
            start = time.monotonic()
            try:
                row = json.loads(line)
                title += ': ' + str(row.get('function_name', '(unknown)'))
                source = row.get('source_diff')
                if not isinstance(source, str):
                    source = '\n'.join(difflib.unified_diff(
                        row.get('source_before', '').splitlines(),
                        row.get('source_after', '').splitlines(),
                        fromfile=str(row.get('file_before', 'before')),
                        tofile=str(row.get('file_after', 'after')), lineterm=''))
                detail += ['### 源代码 diff\n', fence(source, 'diff')]
                paths = []
                for side in ('before', 'after'):
                    key = 'module_ir_' + side
                    value = row.get(key) or row.get('metadata', {}).get(key)
                    if not isinstance(value, str) or not value:
                        raise ValueError(f'缺少 {key}')
                    path = Path(value).expanduser()
                    if not path.is_absolute():
                        path = inp.parent / path
                    path = path.resolve(strict=True)
                    paths.append(path)
                    detail += [f'{side} Module 路径：\n', fence(str(path))]
                    if path not in verified:
                        check = subprocess.run([args.opt, '-passes=verify', '-disable-output', str(path)],
                                               capture_output=True, text=True, timeout=args.timeout)
                        if check.returncode:
                            raise RuntimeError(f'{side} LLVM Verifier 失败：\n{check.stderr}')
                        verified.add(path)
                command = [str(binary), 'diff', '--before', str(paths[0]), '--after', str(paths[1]), '--statistics']
                if args.scope == 'function':
                    name = row.get('function_name')
                    if not isinstance(name, str) or not name:
                        raise ValueError('function 范围需要 function_name')
                    command += ['--function', name]
                if args.no_inline:
                    command += ['--no-inline']
                result = subprocess.run(command, capture_output=True, text=True, timeout=args.timeout)
                (data_dir / f'{index:02d}.stderr.txt').write_text(result.stderr)
                if result.returncode:
                    raise RuntimeError(f'patchir-m 返回 {result.returncode}：\n{result.stderr}')
                patch = result.stdout
                (data_dir / f'{index:02d}.patchir').write_text(patch)
                detail += ['### PatchIR diff\n', fence(patch, 'diff') if patch.strip() else '（空 Diff）\n',
                           '### 匹配统计\n', fence(result.stderr)]
                status = 'OK（空 Diff）' if not patch.strip() else 'OK'
                info = {'index': index, 'sample_id': row.get('sample_id'), 'function': row.get('function_name'),
                        'before': str(paths[0]), 'after': str(paths[1]), 'command': command,
                        'status': status, 'patch_lines': len(patch.splitlines()),
                        'patch_bytes': len(patch.encode()), 'statistics': result.stderr}
            except (ValueError, OSError, RuntimeError, subprocess.TimeoutExpired) as exc:
                failures += 1
                status = 'ERROR'
                detail += ['### 生成失败\n', fence(str(exc))]
                info = {'index': index, 'status': status, 'error': str(exc)}
            info['elapsed_seconds'] = round(time.monotonic() - start, 4)
            summary.append(info)
            sections.append(f'## {title}\n\n状态：{status}\n\n' + '\n'.join(detail))
            print(f'[{index}/{args.count}] {title}: {status}', flush=True)
    header = f'# 前 {len(summary)} 个实例：源代码与 PatchIR 差分\n\n输入：{inp}\n\n'
    header += f'范围：{args.scope}；表达式内联：{not args.no_inline}。成功 {len(summary)-failures}，失败 {failures}。\n\n'
    header += ('源代码 diff 使用数据集 source_diff；PatchIR 由当前二进制重新生成，输入为完整原始 Module，'
               '经 LLVM Verifier 验证。module 范围可能包含当前函数以外的变更；function 范围包含相关全局变量引用闭包、类型及被调用函数的声明变化。'
               '相同 Module 对可能对应多条函数实例，因此出现重复结果是正常现象。空 Diff 不代表源码没有变化。\n\n')
    output.write_text(header + '\n'.join(sections))
    (data_dir / 'summary.json').write_text(json.dumps(summary, ensure_ascii=False, indent=2) + '\n')
    print(f'Markdown: {output}')
    return 1 if failures else 0


if __name__ == '__main__':
    sys.exit(main())
