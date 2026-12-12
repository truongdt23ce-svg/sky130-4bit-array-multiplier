#!/usr/bin/env bash
set -u
cd "$(dirname "$0")/.."
mkdir -p reports
{
    date -Is
    uname -a
    for tool in xschem ngspice magic netgen yosys opensta sta openroad; do
        command -v "$tool" || true
    done
    printf 'PDK_ROOT=%s\n' "${PDK_ROOT:-/usr/local/share/pdk}"
    printf 'PDK=%s\n' "${PDK:-sky130A}"
    pdk_path="${PDK_ROOT:-/usr/local/share/pdk}/${PDK:-sky130A}"
    for rel in libs.tech/ngspice/sky130.lib.spice libs.tech/magic/sky130A.magicrc libs.tech/netgen/sky130A_setup.tcl; do
        if test -f "$pdk_path/$rel"; then printf 'FOUND %s\n' "$pdk_path/$rel";
        else printf 'MISSING %s\n' "$pdk_path/$rel"; fi
    done
    python3 --version
    yosys -V 2>/dev/null || true
    ngspice --version 2>/dev/null || true
} | tee reports/environment.txt
