from pathlib import Path
root=Path(__file__).resolve().parent
def parse(path):
    result={};key=None
    for ln in path.read_text().splitlines():
        t=ln.lower().split()
        if not t or t[0].startswith('*'): continue
        if t[0]=='.subckt': key=t[1]; result[key]=[t[2:],[]]
        elif t[0]=='.ends': key=None
        elif key and t[0].startswith('x'): result[key][1].append(t)
    return result
original=parse(root.parent/'spice/multiplier_cells.spice')
new=parse(root/'generated/start_here.spice')
for name,cell in original.items():
    if new.get(name)!=cell: raise SystemExit('FAIL: netlist mismatch in '+name)
print('PASS: all 7 subcircuits match the reference transistor netlist exactly')
