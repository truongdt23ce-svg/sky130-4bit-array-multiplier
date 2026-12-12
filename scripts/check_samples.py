#!/usr/bin/env python3
"""Check retained voltage samples independently of the recorded PASS field."""
import csv
from pathlib import Path
root=Path(__file__).resolve().parents[1]
for stage in ['prelayout','postlayout']:
    seen=set()
    with (root/'reports'/f'{stage}_samples.csv').open() as f:
        for r in csv.DictReader(f):
            a,b=int(r['a']),int(r['b']); pair=(a,b)
            assert 0<=a<16 and 0<=b<16 and pair not in seen
            seen.add(pair)
            volts=[float(r[f'p{i}_voltage_V']) for i in range(8)]
            assert all(v<=.18 or v>=1.62 for v in volts), pair
            product=sum((v>=1.62)<<i for i,v in enumerate(volts))
            assert product==a*b==int(r['observed'])==int(r['expected']), pair
    assert len(seen)==256
    print(f'{stage}: PASS 256/256 archived voltage samples')
