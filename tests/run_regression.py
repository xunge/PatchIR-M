#!/usr/bin/env python3
"""Independent strict oracle runner. Exit 1 on any regression; never bless output."""
import argparse,csv,json,pathlib,re,subprocess,time
P=pathlib.Path(__file__).resolve().parents[1]
a=argparse.ArgumentParser();a.add_argument('--bin',default=str(P/'build/patchir-m'));a.add_argument('--opt',default='/usr/bin/opt-18');a.add_argument('--timeout',type=int,default=120);args=a.parse_args()
def write(name,rows):
 with (P/name).open('w') as o:
  w=csv.DictWriter(o,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
def norm(s):
 # Only indentation immediately following an edit marker is insignificant.
 return '\n'.join(re.sub(r'^([+-])\s*',r'\1 ',x) for x in s.splitlines()).rstrip('\n')
def call(cmd,timeout=120):return subprocess.run(cmd,text=True,capture_output=True,timeout=timeout)
rows=[];stats=[];issues=[]
truth=json.loads((P/"tests/matching_truth.json").read_text())
for p in sorted((P/'tests/regression').iterdir()):
 if not p.is_dir():continue
 errors=[]
 for side in ('before','after'):
  v=call([args.opt,'-passes=verify','-disable-output',str(p/(side+'.ll'))])
  if v.returncode:errors.append(side+': '+v.stderr)
 out='';st={};status='INVALID_INPUT' if errors else 'FAIL'
 if not errors:
  try:
   r=call([args.bin,'diff','--before',str(p/'before.ll'),'--after',str(p/'after.ll'),'--no-inline','--statistics','--diagnostics',str(p/'pairs.json')],args.timeout)
   out=r.stdout;st=dict((k,int(v)) for k,v in re.findall(r'(\w+)=(\d+)',r.stderr))
   if r.returncode:errors.append(r.stderr)
   elif norm(out)==norm((p/'expected.patchir').read_text()):status='PASS'
  except subprocess.TimeoutExpired:status='TIMEOUT'
 (p/'actual.patchir').write_text(out)
 adds=sum(x.startswith('+') for x in out.splitlines());deletes=sum(x.startswith('-') for x in out.splitlines())
 rows.append(dict(scenario=p.name,status=status,diagnostic=' | '.join(errors)))
 wrong=missed='NA'
 if p.name in truth and (p/'pairs.json').exists():
  actual={(x['before'],x['after']) for x in json.loads((p/'pairs.json').read_text())['pairs'] if x['kind']=='instruction'}
  expected=set(map(tuple,truth[p.name]));wrong=len(actual-expected);missed=len(expected-actual)
 stats.append(dict(scenario=p.name,total_lines=len(out.splitlines()),added_lines=adds,deleted_lines=deletes,modified_lines=st.get('instructions_modified','NA'),unchanged_instructions=st.get('instructions_matched',0)-st.get('instructions_modified',0),matched_instructions=st.get('instructions_matched','NA'),wrong_matches=wrong,missed_matches=missed,tokenizer='lexical-regex-v1',tokens=len(re.findall(r'[%@]?[\w.]+|[^\s\w]',out)),false_diff_lines=adds+deletes if not (p/'expected.patchir').read_text() else 'NA'))
 if status!='PASS':issues.append(dict(scenario=p.name,kind=status,detail='Strict expected text differs; inspect before.ll, after.ll, expected.patchir and actual.patchir. '+ ' | '.join(errors)))
write('test_summary.csv',rows);write('diff_statistics.csv',stats)
if not issues:issues=[dict(scenario='none',kind='none',detail='')]
write('issues.csv',issues)
perf=[]
for n in (10,100,1000,10000):
 p=P/'tests/performance'/str(n);p.mkdir(parents=True,exist_ok=True)
 # Exactly N instructions including ret, one block, dependency chain.
 body=['define i32 @scale(i32 %x) {','entry:']
 for i in range(n-1):body.append(f'  %v{i} = add i32 '+('%x' if i==0 else f'%v{i-1}')+', 1')
 body+= [f'  ret i32 %v{n-2}','}'];text='\n'.join(body)+'\n'
 (p/'before.ll').write_text(text);(p/'after.ll').write_text(text);(p/'expected.patchir').write_text('');(p/'test_metadata.json').write_text(json.dumps({'instructions':n,'workload':'identical single-block dependency chain'}))
 for side in ('before','after'):
  v=call([args.opt,'-passes=verify','-disable-output',str(p/(side+'.ll'))]);assert v.returncode==0,v.stderr
 start=time.perf_counter();status='PASS';out='';err='';rss='NA';matched='NA'
 try:
  r=call(['/usr/bin/time','-f','PEAK_RSS_KB=%M',args.bin,'diff','--before',str(p/'before.ll'),'--after',str(p/'after.ll'),'--no-inline','--statistics','--diagnostics',str(p/'pairs.json')],args.timeout)
  out=r.stdout;err=r.stderr;status='PASS' if r.returncode==0 and not out else 'FAIL'
  m=re.search(r'PEAK_RSS_KB=(\d+)',err);rss=m.group(1) if m else 'NA'
  m=re.search(r'instructions_matched=(\d+)',err);matched=m.group(1) if m else 'NA'
 except subprocess.TimeoutExpired:status='TIMEOUT'
 perf.append(dict(instructions=n,status=status,elapsed_seconds=round(time.perf_counter()-start,6),peak_rss_kb=rss,matched_instructions=matched,output_bytes=len(out.encode()) if status!='TIMEOUT' else 'NA'))
write('performance.csv',perf)
plugin=call([args.opt,'-load-pass-plugin',str(P/'build/libPatchIRPass.so'),'-passes=patchir-snapshot','-disable-output',str(P/'tests/regression/A1_no_change/before.ll')]);(P/'tests/plugin_validation.txt').write_text('command: opt-18 -load-pass-plugin build/libPatchIRPass.so -passes=patchir-snapshot -disable-output tests/regression/A1_no_change/before.ll\nexit='+str(plugin.returncode)+'\n'+plugin.stdout+plugin.stderr)
print('Regression:',sum(r['status']=='PASS' for r in rows),'/',len(rows));print('Performance:',perf);print('Plugin exit:',plugin.returncode)
raise SystemExit(any(r['status']!='PASS' for r in rows))
