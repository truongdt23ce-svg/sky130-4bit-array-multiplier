"""Generate a slow truth-table stimulus. This is NOT a worst-path PPA test."""
from pathlib import Path
import os
root=Path(__file__).resolve().parents[1]
pdk=Path(os.environ.get('PDK_ROOT','/usr/local/share/pdk'))/os.environ.get('PDK','sky130A')
model=pdk/'libs.tech/ngspice/sky130.lib.spice'
lines=['* Full-custom prelayout truth-table test',f'.lib "{model}" tt',
       '.include "spice/multiplier_cells.spice"','VSUPPLY VDD 0 1.8']
# 100ns slots, first change at each new slot plus 1ns. Sample at slot+90ns.
for operand in ['A','B']:
    for bit in range(4):
        def level(k):
            a,b=divmod(k,16)
            return 1.8 * (((a if operand=='A' else b)>>bit)&1)
        pts=['0',str(level(0))]
        for k in range(1,256):
            pts += [f'{k*100+1}n',str(level(k-1)),f'{k*100+1.05}n',str(level(k))]
        pts += ['25600n',str(level(255))]
        lines += [f'V{operand}{bit} {operand}{bit} 0 PWL(']
        for j in range(0,len(pts),16): lines += ['+ '+' '.join(pts[j:j+16])]
        lines += ['+ )']
lines+=['XDUT '+' '.join([f'A{i}' for i in range(4)]+[f'B{i}' for i in range(4)]+[f'P{i}' for i in range(8)])+' VDD 0 array_multiplier_4bit']
lines += [f'CL{i} P{i} 0 10f' for i in range(8)]
lines += ['.control','set ngbehavior=hsa','set ng_nomodcheck','tran 0.5n 25.6u 0 0.1n',
          'set wr_singlescale','set wr_vecnames',
          'wrdata reports/spice_truth_table.txt '+' '.join(f'v(P{i})' for i in range(8)),
          '.endc','.end']
(root/'spice/tb_truth_table.spice').write_text('\n'.join(lines)+'\n')
print('Generated spice/tb_truth_table.spice; 256 vectors, 100 ns dwell, 10 fF/output')
