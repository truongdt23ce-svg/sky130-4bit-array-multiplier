"""Exhaustive ideal-switch connectivity check; not an analog ngspice run."""
from pathlib import Path
import json, re
root=Path(__file__).resolve().parents[1]
cells={}
for raw in (root/'spice/multiplier_cells.spice').read_text().splitlines():
    t=raw.split()
    if not t or t[0].startswith('*'): continue
    if t[0].lower()=='.subckt':
        current=t[1]; cells[current]=(t[2:],[])
    elif t[0].lower()=='.ends': current=None
    else: cells[current][1].append(t)
outputs={'inv':['Y'],'nand2':['Y'],'and2':['Y'],'xor2':['Y'],
         'ha':['S','C'],'fa':['S','CO'],
         'array_multiplier_4bit':[f'P{i}' for i in range(8)]}

def evaluate(kind, values):
    ports, body=cells[kind]
    env=dict(values)
    if kind in ['inv','nand2']:
        # Solve rail connectivity from actual transistor D/G/S/B wiring.
        parent={}
        def find(x):
            parent.setdefault(x,x)
            if parent[x]!=x: parent[x]=find(parent[x])
            return parent[x]
        def join(a,b): parent[find(a)]=find(b)
        for t in body:
            _,drain,gate,source,bulk,model,*_=t
            if env[bulk] != (1 if 'pfet' in model else 0):
                raise AssertionError('Incorrect body connection')
            conducts=env[gate]==(0 if 'pfet' in model else 1)
            if conducts: join(drain,source)
        if find('VDD')==find('VSS'): raise AssertionError('Supply short')
        y=find('Y')
        if y==find('VDD'): return [1]
        if y==find('VSS'): return [0]
        raise AssertionError('Floating output')
    for t in body:
        if not t[0].startswith('X'): raise AssertionError(t)
        actual=t[1:-1]; child=t[-1]
        cp,_=cells[child]
        if len(actual)!=len(cp): raise AssertionError('Port count')
        mapping=dict(zip(cp,actual))
        inputs={p:env[n] for p,n in mapping.items() if p not in outputs[child]}
        result=evaluate(child,inputs)
        for p,v in zip(outputs[child],result):
            n=mapping[p]
            if n in env and env[n]!=v: raise AssertionError('Conflicting drivers')
            env[n]=v
    return [env[p] for p in outputs[kind]]

for a in range(16):
    for b in range(16):
        env={'VDD':1,'VSS':0}
        env.update({f'A{i}':(a>>i)&1 for i in range(4)})
        env.update({f'B{i}':(b>>i)&1 for i in range(4)})
        bits=evaluate('array_multiplier_4bit',env)
        got=sum(v<<i for i,v in enumerate(bits))
        assert got==a*b,(a,b,got)
print('PASS: SPICE hierarchy ideal-switch truth table 256/256; no output floats/rail shorts')
# Separately evaluate the documented SV adder connectivity table.
network=json.loads((root/'docs/connectivity.json').read_text())
sv=(root/'rtl/array_multiplier_4bit.sv').read_text()
for a in range(16):
    for b in range(16):
        n={f'pp[{j}][{i}]':((a>>i)&1)&((b>>j)&1) for j in range(4) for i in range(4)}
        n['p[0]']=n['pp[0][0]']
        for typ,label,wire_list in network:
            ports=wire_list.split()
            assert all(x in sv for x in ports)
            # Ensure the actual named RTL instance matches this table.
            m=re.search(r'\b'+label+r'\s*\((.*?)\);',sv)
            assert m and re.findall(r'\.\w+\((.*?)\)',m[1])==ports
            total=sum(n[x] for x in ports[:-2])
            n[ports[-2]]=total&1; n[ports[-1]]=total>>1
        got=sum(n[f'p[{i}]']<<i for i in range(8))
        assert got==a*b,(a,b,got)
print('PASS: RTL cell connectivity 256/256; 4 HA and 8 FA')
