#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p build reports
python3 scripts/generate_vectors.py
# Icarus fallback excludes concurrent SVA. Questa remains the primary run.
iverilog -g2012 -s tb_multiplier -o build/tb rtl/half_adder.sv rtl/full_adder.sv rtl/array_multiplier_4bit.sv rtl/multiplier_top.sv tb/tb_multiplier.sv
vvp build/tb | tee reports/iverilog.log
