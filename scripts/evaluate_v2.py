#!/usr/bin/env python3
"""Re-evaluate immutable real modules; keep failures and pairing evidence."""
import argparse,csv,hashlib,json,pathlib,subprocess,time
R=pathlib.Path(__file__).resolve().parents[1]
p=argparse.ArgumentParser();p.add_argument('--bin',default=str(R/'build/patchir-m'));p.add_argument('--timeout',type=float,default=60);a=p.parse_args()
out=R/'artifacts/v2-real';out.mkdir(exist_ok=True);rows=[];md=['# 真实前 20 例：v2 重新评估\n\n函数范围，仅包含引用闭包内全局变量。默认关闭内联。匹配数并非匹配准确率。\n']
for row in json.loads((R/'tests/real_cases/manifest.json').read_text()):
 n=row['index'];case=out/f'{n:02d}';case.mkdir(exist_ok=True);paths=[];start=time.perf_counter();status='OK';error='';patch='';stats=''
 try:
  for side in ('before','after'):
   path=R/'tests/real_cases'/row['module_ir_'+side];assert hashlib.sha256(path.read_bytes()).hexdigest()==row['sha256_'+side]
   v=subprocess.run(['opt-18','-passes=verify','-disable-output',str(path)],text=True,capture_output=True,timeout=a.timeout);assert v.returncode==0,v.stderr;paths.append(path)
  cmd=[a.bin,'diff','--before',str(paths[0]),'--after',str(paths[1]),'--function',row['function_name'],'--diagnostics',str(case/'pairs.json'),'--statistics']
  r=subprocess.run(cmd,capture_output=True,text=True,timeout=a.timeout);assert r.returncode==0,r.stderr;patch=r.stdout;stats=r.stderr
  diag=json.loads((case/'pairs.json').read_text());assert all(x['type_compatible'] for x in diag['pairs'])
 except (AssertionError,OSError,subprocess.TimeoutExpired) as e:status='ERROR';error=str(e)
 (case/'diff.patchir').write_text(patch);(case/'statistics.txt').write_text(stats+error)
 rows.append(dict(index=n,function=row['function_name'],optimization=row['optimization'],status=status,elapsed_seconds=round(time.perf_counter()-start,5),lines=len(patch.splitlines()),added=sum(l.startswith('+') for l in patch.splitlines()),deleted=sum(l.startswith('-') for l in patch.splitlines()),error=error))
 md += [f'## {n}: {row["function_name"]} ({row["optimization"]})\n\n状态：{status}\n\n### 源代码 diff\n\n```diff\n{row["source_diff"]}\n```\n\n### PatchIR diff\n\n```diff\n{patch or "(empty)"}\n```\n\n```text\n{stats+error}\n```\n']
 print(n,row['function_name'],status,len(patch.splitlines()),flush=True)
with (out/'summary.csv').open('w') as f:w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
(out/'examples.md').write_text('\n'.join(md));raise SystemExit(any(x['status']!='OK' for x in rows))
