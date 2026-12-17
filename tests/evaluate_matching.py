#!/usr/bin/env python3
"""Compare emitted identities against separately authored complete synthetic truth."""
import json,pathlib,subprocess,tempfile,csv,sys
r=pathlib.Path(__file__).resolve().parents[1];binary=sys.argv[1] if len(sys.argv)>1 else str(r/'build/patchir-m');rows=[]
truth=json.loads((r/'tests/matching_truth.json').read_text())
with tempfile.TemporaryDirectory() as d:
 for name,expected in truth.items():
  p=r/'tests/regression'/name;diag=pathlib.Path(d)/'pairs.json'
  v=subprocess.run([binary,'diff','--before',str(p/'before.ll'),'--after',str(p/'after.ll'),'--diagnostics',str(diag)],capture_output=True,text=True);assert v.returncode==0,v.stderr
  actual={(x['before'],x['after']) for x in json.loads(diag.read_text())['pairs'] if x['kind']=='instruction'};expected=set(map(tuple,expected));correct=len(actual&expected);wrong=len(actual-expected);missed=len(expected-actual)
  rows.append(dict(scenario=name,matched=len(actual),correct=correct,wrong_matches=wrong,missed_matches=missed,precision=correct/len(actual) if actual else 1,recall=correct/len(expected) if expected else 1))
with (r/'artifacts/matching_accuracy.csv').open('w') as f:w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
print(rows);sys.exit(any(x['wrong_matches'] or x['missed_matches'] for x in rows))
