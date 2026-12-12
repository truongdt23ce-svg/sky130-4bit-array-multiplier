# 4-bit Array Multiplier | SKY130 CMOS

A 4 × 4-bit unsigned multiplier implemented using both **full-custom CMOS** and **standard-cell ASIC** design flows, from transistor-level schematics and RTL to physical layout and verification.

VLSI Final Project 13 · SKY130 (130 nm) · SystemVerilog · Xschem · Magic · ngspice · Netgen · OpenLane 2

## Results at a glance

| Verification | Archived result |
| --- | ---: |
| RTL simulation | 256/256 PASS |
| Pre-layout transistor simulation | 256/256 PASS |
| Post-layout RC simulation | 256/256 PASS |
| Combinational gate-level simulation | 256/256 PASS |
| Registered gate-level simulation | 256/256 PASS |
| Full-custom array LVS | Circuits match uniquely |
| Standard-cell DRC / LVS / antenna violations | 0 / 0 / 0 (both designs) |

[Verification logs and data](reports/validation.md) · [Reproduction guide](docs/reproduce.md)

## Architecture

The datapath produces an 8-bit unsigned product (0–225) using 16 AND2 partial products, 4 half adders and 8 full adders. The full-custom schematic contains 536 MOS transistors, excluding taps and the registered wrapper.

The registered wrapper accepts one valid pair per clock cycle, with synchronous active-low reset and no output backpressure. The standard-cell timing budget is 10 ns.

[RTL source](rtl/) · [Architecture and interface contract](docs/architecture.md)

```mermaid
flowchart LR
    A[4-bit multiplier] --> B[SystemVerilog RTL]
    A --> C[CMOS schematic]
    B --> D[RTL verification]
    D --> E[OpenLane RTL-to-GDSII]
    E --> F[STA and physical checks]
    C --> G[Pre-layout SPICE]
    G --> H[Magic layout]
    H --> I[LVS and RC extraction]
    I --> J[Post-layout verification]
```

## Full-custom CMOS

[Xschem schematics](xschem/) · [Transistor netlist](spice/multiplier_cells.spice) · [Magic layout](layout/) · [LVS evidence](layout/multiplier_lvs.log) · [RC extracted netlist](layout/multiplier_pex_rc.spice)

![Full-custom multiplier layout](docs/images/full_custom_layout.png)

*Preview of selected layers of the actual flattened Magic geometry, not a tool screenshot or DRC certificate.*

![Post-layout waveform](docs/images/pex_waveform.png)

| Archived SPICE measurement | Result |
| --- | ---: |
| Maximum observed delay in quick test | 4.4418 ns |
| Mean supply power in full 256-pair test | 28.07867 µW |
| Nominal supply / output load | 1.8 V / 10 fF |

[Delay](reports/pex_delay.txt) · [Power measurement excerpt](reports/pex_power.txt) · [Post-layout samples](reports/postlayout_samples.csv)

## Standard-cell ASIC

Both combinational and registered implementations completed the archived OpenLane flow. CTS is disabled for the combinational core.

| Metric | Combinational | Registered |
| --- | ---: | ---: |
| Standard cells (reported instance count) | 110 | 144 |
| Instance area (µm²) | 524.253 | 869.584 |
| Die area (µm²) | 3,600 | 4,900 |
| Worst setup slack (ns) | +3.122 | +4.223 |
| Worst hold slack (ns) | +2.203 | +0.177 |
| Setup / hold violations | 0 / 0 | 0 / 0 |
| Estimated total power, nominal TT (µW) | 31.13 | 141.59 |
| Magic / KLayout DRC errors | 0 / 0 | 0 / 0 |
| LVS / antenna violations | 0 / 0 | 0 / 0 |

| Combinational | Registered |
| --- | --- |
| ![Combinational layout](docs/images/comb_layout.png) | ![Registered layout](docs/images/registered_layout.png) |
| [GDSII](results/comb/gds/array_multiplier_4bit.gds) · [Reports](results/comb/reports/) · [Metrics](results/comb/metrics.json) | [GDSII](results/registered/gds/multiplier_top.gds) · [Reports](results/registered/reports/) · [Metrics](results/registered/metrics.json) |

*Layout previews show actual top-level geometry without cell interiors. Open GDSII in KLayout for the full hierarchy. Slack is evaluated at the 10 ns timing budget, not measured Fmax. SPICE and STA power use different analysis conditions and are not directly comparable.*

## Functional verification

![Post-layout exhaustive verification](docs/images/postlayout_verification.png)

All 256 unsigned input pairs are covered. The registered RTL and gate-level logs also record 266 checked cycles, 3 resets and 4 bubbles. The archived analog data retains actual sampled output voltages, not just a PASS label.

## Quick start

From the repository root (Python 3; Icarus Verilog for RTL simulation):

```bash
python3 scripts/check_structure.py
python3 scripts/check_samples.py
bash scripts/run_iverilog.sh
```

The first two commands check connectivity and archived voltages without a PDK. The third runs a fresh RTL simulation. See the [reproduction guide](docs/reproduce.md) for SPICE, Xschem, Magic, Questa and OpenLane.

## Repository map

| Directory | Contents |
| --- | --- |
| `rtl/`, `tb/`, `vectors/` | RTL, testbenches and golden vectors |
| `xschem/`, `spice/`, `layout/` | Transistor schematics, simulation decks, layout, LVS and PEX |
| `asic/`, `synthesis/` | OpenLane configurations, compatible RTL and mapped netlists |
| `scripts/` | Generation and verification scripts |
| `results/` | Final GDSII, DEF, LEF, netlists, metrics and selected signoff reports |
| `reports/` | Simulation logs, VCDs, voltage samples and measured SPICE results |
| `docs/` | Architecture, reproduction guide and figures |

## Scope and limitations

- The original archive lacks `sky130_fd_pr__nfet_01v8_GBDBT9.mag`, referenced by the hierarchical NAND2 layout. The flattened multiplier layout is included and has no child references. Restore the missing cell for hierarchical layout reproduction.
- Full-custom final DRC-clean evidence, measured area and Questa SVA runtime evidence are not available. Standard-cell signoff results do not establish full-custom DRC or fabrication readiness.
- Archived pre-layout SPICE uses SKY130A; PEX uses SKY130B, model revision `44a43c23c81b45b8e774ae7a84899a5a778b6b0b`. Use matching models when reproducing results. Both OpenLane runs report 441 lint warnings and zero lint errors.
- Results are from archived runs. Portfolio packaging rechecks retained samples and connectivity, but does not rerun EDA tools. Intermediate run trees and full transient traces are excluded.

## Authors

- Đàm Phúc Tuấn — 23CE086
- Dương Thanh Trường — 23CE083

Class 23IC · VLSI Final Project 13

No project license has been selected. Review team consent and third-party PDK/standard-cell redistribution terms before public publication.
