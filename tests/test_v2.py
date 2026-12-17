#!/usr/bin/env python3
import pathlib,subprocess,tempfile,sys,json
BIN=str(pathlib.Path(sys.argv[1]).resolve()) if len(sys.argv)>1 else str(pathlib.Path('build/patchir-m').resolve())

def diff(a,b,*opts):
 with tempfile.TemporaryDirectory() as tmp:
  p=pathlib.Path(tmp)
  for n,s in [('a',a),('b',b)]:
   (p/(n+'.ll')).write_text(s)
   v=subprocess.run(['opt-18','-passes=verify','-disable-output',str(p/(n+'.ll'))],capture_output=True,text=True);assert v.returncode==0,v.stderr
  r=subprocess.run([BIN,'diff','--before',str(p/'a.ll'),'--after',str(p/'b.ll'),*opts],capture_output=True,text=True)
  assert r.returncode==0,r.stderr
  return r.stdout

def f(body,args='i32 %x'):return 'define i32 @f('+args+') {\n'+body+'\n}\n'

def test_name_cycle():
 a=f('entry:\n %a = add i32 %x, 1\n %b = mul i32 %a, 2\n ret i32 %b')
 b=f('entry:\n %b = add i32 %x, 1\n %a = mul i32 %b, 2\n ret i32 %a')
 assert diff(a,b)=='',diff(a,b)

def test_phi():
 a=f('entry:\n br i1 true, label %l, label %r\nl:\n br label %j\nr:\n br label %j\nj:\n %p = phi i32 [ %x, %l ], [ 2, %r ]\n ret i32 %p')
 b=a.replace('[ %x, %l ], [ 2, %r ]','[ 2, %r ], [ %x, %l ]').replace('%l','%left').replace('\nl:','\nleft:')
 assert diff(a,b)=='',diff(a,b)

def test_scope():
 a='@unused = global i32 1\n'+f('entry:\n ret i32 %x')
 assert diff(a,a.replace('global i32 1','global i32 2'),'--function','f')==''

def test_move():
 a=f('entry:\n %a = add i32 %x, 1\n br label %tail\ntail:\n ret i32 %a')
 b=f('entry:\n br label %tail\ntail:\n %a = add i32 %x, 1\n ret i32 %a')
 assert diff(a,b)=='',diff(a,b)

def test_argument_insert():
 a=f('entry:\n %a = add i32 %y, 1\n ret i32 %a','ptr %path, i32 %y')
 b=f('entry:\n %a = add i32 %y, 1\n ret i32 %a','ptr %path, i1 %flag, i32 %y')
 s=diff(a,b);assert ' add ' not in s and ' ret ' not in s,s

def test_global_rename():
 a='@.str.1 = private constant [2 x i8] c"a\\00"\ndefine ptr @f() {\n ret ptr @.str.1\n}\n'
 assert diff(a,a.replace('.str.1','.str.2'),'--function','f')==''

def test_attributes():
 a='declare void @g()\n'+f('entry:\n call void @g() #0\n ret i32 %x')+'attributes #0 = { nounwind }\n'
 b=a.replace('#0','#9')
 assert diff(a,b)=='',diff(a,b)
 assert diff(a,b.replace('nounwind','cold'))!=''

def test_metadata_content():
 a='define void @other(ptr %p) {\n store i32 0, ptr %p, !nontemporal !0\n ret void\n}\n'+f('entry:\n %v = load i32, ptr null, !range !1\n ret i32 %v')+'!0 = !{i32 1}\n!1 = !{i32 0, i32 8}\n'
 b=a.replace('!0','!9').replace('!1','!8')
 assert diff(a,b)=='',diff(a,b)
 changed=b.replace('i32 0, i32 8','i32 0, i32 9')
 result=diff(a,changed,'--function','f')
 assert '!range !{i32 0, i32 8}' in result and '!range !{i32 0, i32 9}' in result,result

def test_numeric_slots():
 a='define i32 @f(i32 %0) {\n %2 = add i32 %0, 1\n %3 = mul i32 %2, 2\n ret i32 %3\n}\n'
 b='define i32 @f(i32 %a) {\nentry:\n %b = add i32 %a, 1\n %c = mul i32 %b, 2\n ret i32 %c\n}\n'
 assert diff(a,b)=='',diff(a,b)

def test_phi_type_constraint():
 a='define void @f(ptr %p, i64 %n) {\nentry:\n br label %join\njoin:\n %a = phi ptr [ %p, %entry ]\n ret void\n}\n'
 b=a.replace('phi ptr [ %p','phi i64 [ %n')
 text=diff(a,b)
 assert '-   %a = phi ptr' in text and 'phi i64' in text,text

def test_global_dependency_closure():
 a='@leaf = private constant i32 1\n@ptr = private constant ptr @leaf\n@unused = constant i32 99\ndefine ptr @f() {\n ret ptr @ptr\n}\n'
 text=diff(a,a.replace('i32 1\n','i32 2\n').replace('i32 99','i32 88'),'--function','f')
 assert '@leaf' in text and '@unused' not in text,text

def test_meaningful_function_attribute():
 a=f('entry:\n ret i32 %x').replace(') {',') nounwind {')
 assert diff(a,a.replace('nounwind','cold'))!=''

def test_cyclic_metadata():
 a='define void @f() {\nentry:\n br label %loop\nloop:\n br label %loop, !llvm.loop !0\n}\n!0 = distinct !{!0, !1}\n!1 = !{!"llvm.loop.unroll.disable"}\n'
 b=a.replace('!0','!9').replace('!1','!8')
 assert diff(a,b)=='',diff(a,b)
 text=diff(a,b.replace('unroll.disable','unroll.enable'))
 assert 'unroll.disable' in text and 'unroll.enable' in text,text

def test_memory_order_change():
 a='define void @f(ptr %p) {\n store i32 1, ptr %p\n store i32 2, ptr %p\n ret void\n}\n'
 b=a.replace('i32 1','i32 9').replace('i32 2','i32 1').replace('i32 9','i32 2')
 assert diff(a,b)!='','Memory order changed but diff is empty'

def test_argument_reorder():
 a=f('entry:\n %v = sub i32 %x, %y\n ret i32 %v','i32 %x, i32 %y')
 b=a.replace('i32 %x, i32 %y','i32 %y, i32 %x')
 assert diff(a,b)!='','Parameter contract changed but diff is empty'

def test_inline_optional():
 a=f('entry:\n ret i32 %x')
 b=f('entry:\n %v = add i32 %x, 1\n ret i32 %v')
 plain=diff(a,b);compact=diff(a,b,'--inline')
 assert 'add i32' in compact and plain!=compact,(plain,compact)
 assert '%v = add' not in compact,compact

def test_referenced_type_layout():
 a='%S = type { i32, i32 }\ndefine ptr @f(ptr %p) {\n %a = getelementptr %S, ptr %p, i32 0, i32 1\n ret ptr %a\n}\n'
 text=diff(a,a.replace('{ i32, i32 }','{ i64, i32 }'),'--function','f')
 assert 'type { i32, i32 }' in text and 'type { i64, i32 }' in text,text

def test_callee_attributes():
 a='declare void @g() nounwind\ndefine void @f() {\n call void @g()\n ret void\n}\n'
 b=a.replace('nounwind','cold')
 assert diff(a,b)!=''
 assert diff(a,b,'--function','f')!=''

def test_large_constant_edit():
 body='entry:\n %v0 = add i32 %x, 1\n'+'\n'.join(f' %v{i} = add i32 %v{i-1}, 1' for i in range(1,2000))+'\n ret i32 %v1999'
 a=f(body);b=a.replace('add i32 %x, 1','add i32 %x, 2')
 text=diff(a,b)
 assert sum(x.startswith('+') for x in text.splitlines())==1,text[:400]
 assert sum(x.startswith('-') for x in text.splitlines())==1,text[:400]

def test_phi_incoming_add_delete():
 a=f('entry:\n br i1 true, label %l, label %r\nl:\n br label %j\nr:\n br label %j\nj:\n %p = phi i32 [ %x, %l ], [ 2, %r ]\n ret i32 %p')
 b=a.replace('label %r\nl:', 'label %third\nthird:\n br label %j\nl:').replace('[ 2, %r ]','[ 2, %r ], [ 3, %third ]')
 for before,after in [(a,b),(b,a)]:
  text=diff(before,after)
  phis=[l for l in text.splitlines() if 'phi i32' in l]
  assert len(phis)==2,text
  assert all('%l' not in l and '%r' not in l and '%third' not in l for l in phis),text
  assert any('[ 3, %bb' in l for l in phis),text

def test_quoted_ssa_and_literal():
 a='@g = private constant [3 x i8] c"%a\\00"\n'+f('entry:\n %"a x" = add i32 %x, 1\n %b = mul i32 %"a x", 2\n ret i32 %b')
 b=a.replace('%"a x"','%b').replace('%b = mul','%"a x" = mul').replace('ret i32 %b','ret i32 %"a x"')
 assert diff(a,b)=='',diff(a,b)

def test_diagnostics_deterministic():
 a=f('entry:\n %a = add i32 %x, 1\n ret i32 %a')
 with tempfile.TemporaryDirectory() as t:
  p=pathlib.Path(t)/'pairs.json'
  diff(a,a,'--diagnostics',str(p));first=p.read_text();d=json.loads(first)
  assert len([x for x in d['pairs'] if x['kind']=='instruction'])==2
  assert all(x['operand_conflicts']==0 for x in d['pairs'])
  for _ in range(3):
   diff(a,a,'--diagnostics',str(p));assert p.read_text()==first

if __name__=='__main__':
 failures=0
 for name,test in list(globals().items()):
  if name.startswith('test_'):
   try:test();print(name,'PASS')
   except AssertionError as e:failures+=1;print(name,'FAIL',str(e))
 sys.exit(bool(failures))
