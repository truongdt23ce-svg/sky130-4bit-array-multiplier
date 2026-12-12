# OpenLane configurations

`comb/` implements the combinational core and `registered/` the clocked wrapper. Each retains the original Yosys-compatible source snapshot used by the archived flow (the partial-product generate loop declares `genvar` separately). The canonical design is under `../rtl/`. Update both flow snapshots deliberately if the canonical RTL changes, and rerun verification. See [reproduction guide](../docs/reproduce.md).
