#!/usr/bin/env python3
"""Copy first 20 original modules and source diffs, retaining content hashes."""
import hashlib,itertools,json,pathlib,shutil
p=pathlib.Path.home()/'projects/patchdec/runs/clang18_full_llvm_project45/batch-16/normalized/train.jsonl'
out=pathlib.Path(__file__).resolve().parents[1]/'tests/real_cases';out.mkdir(exist_ok=True)
rows=[]
for i,l in enumerate(itertools.islice(p.open(),20),1):
 d=json.loads(l);r={k:d.get(k) for k in ('sample_id','function_name','source_diff','file_before','file_after','optimization','architecture','compiler_version')};r['index']=i
 for side in ('before','after'):
  src=pathlib.Path(d['metadata']['module_ir_'+side]);digest=hashlib.sha256(src.read_bytes()).hexdigest();dst=out/(digest+'.ll')
  if not dst.exists():shutil.copyfile(src,dst)
  r['module_ir_'+side]=dst.name;r['sha256_'+side]=digest
 rows.append(r)
(out/'manifest.json').write_text(json.dumps(rows,ensure_ascii=False,indent=2)+'\n');print(len(rows),'cases;',len(list(out.glob('*.ll'))),'unique modules')
