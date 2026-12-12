# Verification evidence

| Check | Archived result | Evidence |
| --- | --- | --- |
| RTL exhaustive + protocol | 256/256; 266 cycles, 3 resets, 4 bubbles | [log](iverilog.log), [VCD](multiplier.vcd) |
| Pre-layout SPICE | 256/256 | [actual voltage samples](prelayout_samples.csv) |
| Post-layout RC SPICE | 256/256 | [actual voltage samples](postlayout_samples.csv), [validation](pex_validation.txt) |
| Gate-level combinational | 256/256 | [log](gate_comb.log), [VCD](gate_comb.vcd) |
| Gate-level registered | 256/256; 266 cycles | [log](gate_registered.log), [VCD](gate_registered.vcd) |
| Full-custom array LVS | Circuits match uniquely | [Netgen log](../layout/multiplier_lvs.log) |
| Standard-cell physical checks | DRC/LVS/antenna and setup/hold violations zero | [comb reports](../results/comb/reports/), [registered reports](../results/registered/reports/) |

The CSVs retain the nearest original simulation sample at each 100 ns slot + 90 ns, including all eight output voltages. PASS requires each voltage <=0.18 V or >=1.62 V and decoded product equal to A*B. `python3 scripts/check_samples.py` rechecks archived data, not a fresh analog run.

Observed PEX delay: [4.4418 ns maximum in quick stimulus](pex_delay.txt), not exhaustive worst-case timing. Mean simulated supply power: [28.07867 µW](pex_power.txt), measured from 1 ns to 25.6 µs. Full-custom DRC=0, area and Questa SVA runtime are not established.

The final standard-cell reports retain the original multi-corner STA summary, nominal TT power report, Magic DRC report, KLayout DRC JSON, Netgen LVS report and final antenna summary for each implementation. Original file names are simplified; contents are unchanged.
