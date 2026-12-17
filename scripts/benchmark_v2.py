#!/usr/bin/env python3
"""Repeated wall-time and GNU time peak RSS for identical and one-edit modules."""
import argparse,csv,pathlib,re,statistics,subprocess,tempfile,time
R=pathlib.Path(__file__).resolve().parents[1];p=argparse.ArgumentParser();p.add_argument('--repeats',type=int,default=3);p.add_argument('--timeout',type=float,default=60);p.add_argument('--bin',default=str(R/'build/patchir-m'));a=p.parse_args();rows=[]
with tempfile.TemporaryDirectory() as tmp:
 tmp=pathlib.Path(tmp)
 for n in (10,100,1000,10000):
  body=['define i32 @scale(i32 %x) {','entry:']+[f' %v{i} = add i32 '+('%x' if i==0 else f'%v{i-1}')+', 1' for i in range(n-1)]+[f' ret i32 %v{n-2}','}'];text='\n'.join(body)+'\n';before=tmp/'before.ll';after=tmp/'after.ll';before.write_text(text)
  for workload in ('identical','constant-edit'):
   after.write_text(text if workload=='identical' else text.replace('add i32 %x, 1','add i32 %x, 2'))
   for path in (before,after):subprocess.run(['opt-18','-passes=verify','-disable-output',str(path)],check=True,capture_output=True)
   for repeat in range(a.repeats):
    t=time.perf_counter();status='PASS';rss=matched=size='NA'
    try:
     r=subprocess.run(['/usr/bin/time','-f','RSS_KB=%M',a.bin,'diff','--before',str(before),'--after',str(after),'--statistics'],capture_output=True,text=True,timeout=a.timeout)
     status='PASS' if r.returncode==0 else 'FAIL';m=re.search(r'RSS_KB=(\d+)',r.stderr);rss=int(m[1]) if m else 'NA';m=re.search(r'instructions_matched=(\d+)',r.stderr);matched=int(m[1]) if m else 'NA';size=len(r.stdout.encode())
    except subprocess.TimeoutExpired:status='TIMEOUT'
    rows.append(dict(instructions=n,workload=workload,repeat=repeat+1,status=status,elapsed_seconds=round(time.perf_counter()-t,6),peak_rss_kb=rss,matched_instructions=matched,output_bytes=size))
with (R/'artifacts/performance_repeated.csv').open('w') as f:w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
print('Repeated measurements:',len(rows));raise SystemExit(any(r['status']!='PASS' for r in rows))
