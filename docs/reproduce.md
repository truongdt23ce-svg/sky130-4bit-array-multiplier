# Reproduction and review guide

Run shell commands from the repository root in Ubuntu/WSL. Install the necessary tools and SKY130 PDK separately. The archived run outputs are evidence, not a substitute for a new successful run.

## 1. RTL

```bash
bash scripts/check_environment.sh
python3 scripts/generate_vectors.py
python3 scripts/check_structure.py
bash scripts/run_iverilog.sh
```

For Questa, open the Transcript and run `do /absolute/path/to/repository/scripts/run_questa.do`. The script resolves the project root automatically. Icarus excludes concurrent SVA; run Questa separately for assertion runtime evidence. View `reports/multiplier.vcd` using GTKWave.

## 2. Schematic and SPICE

```bash
cd xschem
xschem --rcfile ./xschemrc start_here.sch
# Return to repo root before running shell simulation commands.
cd ..
python3 scripts/check_samples.py
```

Generate a new entry schematic netlist in `xschem/generated/start_here.spice` using Xschem, then run `python3 xschem/check_roundtrip.py` from the repository root. The generated files are not included.

For fresh SPICE runs, specify your actual installed model directories (these are examples):

```bash
python3 scripts/run_spice.py prelayout --pdk-dir /usr/local/share/pdk/sky130A
python3 scripts/check_spice.py
python3 scripts/run_spice.py postlayout --pdk-dir /path/to/sky130B
python3 scripts/run_spice.py quick --pdk-dir /path/to/sky130B
```

The launcher writes temporary decks/logs under `build/`; the deck itself writes raw voltage tables to `reports/` (ignored for the two full traces). The quick test generates `reports/pex_quick.txt` (ignored by Git). The PEX decks use a placeholder model path instead of the original personal WSL path; the launcher substitutes the installed model path. The archived SKY130B model revision was `44a43c23c81b45b8e774ae7a84899a5a778b6b0b`. The PEX full run uses the flattened RC netlist and requires the original model revision for reproducibility. The original `check_spice.py` validates the pre-layout output; apply the same 90 ns sample/threshold method to fresh PEX data. The included sample checker validates archived CSV only.

## 3. Magic / LVS / PEX

Open `layout/multiplier_flat.mag` with Magic configured for SKY130A. This is the flattened layout; the hierarchical `array_multiplier_4bit.mag` depends on the missing NAND2 transistor subcell listed in README. Restore that cell first. In Magic, run `drc check`, `drc catchup`, `drc count total` and record the output. Do not assume zero errors from earlier LVS. The extracted layout SPICE, reference transistor SPICE, LVS logs and PEX decks are preserved. Use Netgen with the matching SKY130 setup file to repeat LVS; use Magic extraction to regenerate parasitic data. See the mapping and routing Tcl files in `layout/` for hierarchy and routing work (not a fully automated full-custom flow).

## 4. OpenLane 2

Within your installed OpenLane 2 environment, use the archived configuration files:

```bash
openlane asic/comb/config.json
openlane asic/registered/config.json
```

Use your installed PDK/PDK root or Docker invocation as appropriate. These are standard CLI entry points, not a tested new run in this packaging environment. The original full run directories and resolved settings are not distributed in this portfolio. RTL compatibility copies remain intact because they were used for synthesis. Compare selected STA, DRC, LVS and antenna reports in `results/*/reports/` and open each GDS in KLayout. Gate-level testbenches are in `tb/`; compile with the appropriate mapped or final logical Verilog netlist and installed `sky130_fd_sc_hd` cell simulation models (including primitives), using the correct top module. Archived logs do not uniquely identify the compiled netlist path; do not treat a new simulation as identical without verifying that choice. Gate-level VCDs can be viewed directly in GTKWave.

## 5. Evidence provenance

`reports/prelayout_samples.csv` and `reports/postlayout_samples.csv` were extracted from the original full ngspice traces using nearest sample to (100*k+90) ns, k=16*A+B. Every original selected voltage is retained; no interpolation or regenerated signal values. `docs/images/` visualizes retained numerical samples and selected original Magic geometry. These are generated previews, not tool screenshots. `reports/validation.md` documents actual results and outstanding checks. The full run archive is retained separately by the project authors.
