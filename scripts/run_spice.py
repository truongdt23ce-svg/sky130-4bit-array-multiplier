#!/usr/bin/env python3
"""Run an archived deck with an explicitly supplied installed PDK directory."""
import argparse, pathlib, re, subprocess
p=argparse.ArgumentParser();p.add_argument('test',choices=['prelayout','postlayout','quick']);p.add_argument('--pdk-dir',required=True,type=pathlib.Path,help='Directory ending in sky130A or sky130B');a=p.parse_args()
root=pathlib.Path(__file__).resolve().parents[1]
model=(a.pdk_dir/'libs.tech/ngspice/sky130.lib.spice').resolve()
if not model.is_file(): p.error(f'Model not found: {model}')
decks={'prelayout':'tb_truth_table','postlayout':'tb_pex_full','quick':'tb_pex_quick'}
name=decks[a.test]; original=(root/'spice'/f'{name}.spice').read_text()
# Use same TT section and stimuli, changing only the model path in a temporary deck.
text,n=re.subn(r'(?m)^\.lib "[^"]+" tt$',lambda m:f'.lib "{model}" tt',original,count=1)
if n!=1: raise SystemExit('Expected one model directive')
(root/'build').mkdir(exist_ok=True); deck=root/'build'/f'{name}.spice';deck.write_text(text)
log=root/'build'/f'{name}.log'
with log.open('w') as f: result=subprocess.run(['ngspice','-b',str(deck)],cwd=root,stdout=f,stderr=subprocess.STDOUT)
print(f'Exit code {result.returncode}; log: {log}')
raise SystemExit(result.returncode)
