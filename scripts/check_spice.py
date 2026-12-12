from pathlib import Path
from bisect import bisect_left
root=Path(__file__).resolve().parents[1]
rows=[]
with (root/'reports/spice_truth_table.txt').open() as f:
    for line in f:
        try: row=list(map(float,line.split()))
        except ValueError: continue
        if len(row)!=9: raise SystemExit('Expected time plus eight voltages')
        rows.append(row)
if not rows: raise SystemExit('No simulation data')
times=[x[0] for x in rows]
for k in range(256):
    target=(k*100+90)*1e-9
    if target<times[0] or target>times[-1]: raise SystemExit(f'Missing sample {k}')
    j=bisect_left(times,target)
    row=min(rows[max(0,j-1):j+1],key=lambda x:abs(x[0]-target))
    # Reject intermediate voltages rather than classifying any >0.9V as valid.
    if any(not (v<=0.18 or v>=1.62) for v in row[1:]):
        raise SystemExit(f'Unsettled/invalid logic levels at pair {k}: {row}')
    got=sum((v>=1.62)<<bit for bit,v in enumerate(row[1:]))
    a,b=divmod(k,16)
    if got!=a*b: raise SystemExit(f'FAIL {a}*{b}: got {got}, expected {a*b}')
print('PASS: transistor truth table 256/256 (TT, 1.8V, 10fF/output)')
