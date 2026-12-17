import pathlib,subprocess,sys,tempfile
root=pathlib.Path(__file__).resolve().parents[1];binary=pathlib.Path(sys.argv[1]);plugin=pathlib.Path(sys.argv[2]);case=root/'tests/fixtures/operand_change'
with tempfile.TemporaryDirectory() as d:
 output=pathlib.Path(d)/'plugin.patchir'
 before=str(case/'before.ll');after=str(case/'after.ll')
 r=subprocess.run(['opt-18','-load-pass-plugin',str(plugin),f'-passes=patchir-diff<{before};output={output}>','-disable-output',after],capture_output=True,text=True);assert r.returncode==0,r.stderr
 cli=subprocess.run([str(binary),'diff','--before',before,'--after',after],capture_output=True,text=True,check=True)
 assert output.read_text()==cli.stdout,(output.read_text(),cli.stdout)
 print('Plugin loaded, dual-module core diff matches CLI')
