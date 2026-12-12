# Array structure and port contract

Unsigned core: a[3:0], b[3:0] -> p[7:0], maximum 225.
pp[row][bit] = b[row] & a[bit], weight 2^(row+bit).
Sixteen partial products, four half adders and eight full adders.
Reduction level 1 operates independently on columns 1..4.
Reduction level 2 operates independently on columns 2..5.
Final row propagates carry across columns 3..6 to product bit 7.
Only the partial-product generation uses a generate loop. Explicit cell instances
make the physical 4-bit array easy to trace into schematics and LVS. This is a
fixed-width implementation, not a claim of a parameterized N-bit architecture.

| Level | Cells | Input bit weights | Sum weights | Carry weights |
|---|---|---|---|---|
| 1 | ha_10, fa_11, fa_12, ha_13 | 1, 2, 3, 4 | 1, 2, 3, 4 | 2, 3, 4, 5 |
| 2 | ha_20, fa_21, fa_22, fa_23 | 2, 3, 4, 5 | 2, 3, 4, 5 | 3, 4, 5, 6 |
| Final | ha_30, fa_31, fa_32, fa_33 | 3, 4, 5, 6 | 3, 4, 5, 6 | 4, 5, 6, 7 |

Wrapper: no input registers. A valid pair stable before edge k produces a
registered product after edge k. Throughput: one result each cycle. ready_o=1.
Synchronous active-low reset overrides valid. On a bubble valid_o=0; p holds.
There is no output-ready/backpressure interface. Do not describe this as a
fully elastic ready/valid pipeline. A two-state validity tracker is sufficient;
an artificial multi-cycle FSM would add latency without serving this contract.

SVA resides inside wrapper RTL, enabled by ENABLE_SVA for Questa and excluded
from synthesis. Named property/assert/cover syntax is retained. Concurrent
sampling sees register updates at the following sampling edge, which is why
|=> appears despite the functional same-edge registered-output contract.

Full-custom CMOS baseline: static NAND-based XOR; full swing, regular gate
hierarchy and uncomplicated LVS. Not optimized for transistor count or delay.
Per cell: inverter 2 MOS, NAND2 4, AND2 6, XOR2 16, HA 22, FA 44.
Datapath total: 16*6 + 4*22 + 8*44 = 536 MOS, excluding taps and shell.
Widths are starting assumptions, not characterized optimum sizing. Source/drain
geometry is not layout extracted; only post-layout PEX supports final PPA claims.
