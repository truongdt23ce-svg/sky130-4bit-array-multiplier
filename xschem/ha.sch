v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {HA - hierarchical CMOS} 60 -80 0 0 0.45 0.45 {}
T {Select a block and press e to inspect its circuit. Ctrl+e returns. Same labels are electrically connected.} 60 -35 0 0 0.22 0.22 {}
C {ipin.sym} 50 80 0 0 {name=p1 lab=A}
C {ipin.sym} 50 135 0 0 {name=p2 lab=B}
C {opin.sym} 50 190 0 0 {name=p3 lab=S}
C {opin.sym} 50 245 0 0 {name=p4 lab=C}
C {iopin.sym} 50 300 0 0 {name=p5 lab=VDD}
C {iopin.sym} 50 355 0 0 {name=p6 lab=VSS}
C {xor2.sym} 400 220 0 0 {name=X0}
N 300 200.0 235 200.0 {lab=A}
C {label.sym} 235 200.0 0 0 {name=l1 lab=A}
N 300 240.0 235 240.0 {lab=B}
C {label.sym} 235 240.0 0 0 {name=l2 lab=B}
N 500 220.0 565 220.0 {lab=S}
C {label.sym} 565 220.0 0 0 {name=l3 lab=S}
N 400 120 400 90 {lab=VDD}
C {label.sym} 400 90 0 0 {name=l4 lab=VDD}
N 400 320 400 350 {lab=VSS}
C {label.sym} 400 350 0 0 {name=l5 lab=VSS}
C {and2.sym} 400 600 0 0 {name=X1}
N 300 580.0 235 580.0 {lab=A}
C {label.sym} 235 580.0 0 0 {name=l6 lab=A}
N 300 620.0 235 620.0 {lab=B}
C {label.sym} 235 620.0 0 0 {name=l7 lab=B}
N 500 600.0 565 600.0 {lab=C}
C {label.sym} 565 600.0 0 0 {name=l8 lab=C}
N 400 500 400 470 {lab=VDD}
C {label.sym} 400 470 0 0 {name=l9 lab=VDD}
N 400 700 400 730 {lab=VSS}
C {label.sym} 400 730 0 0 {name=l10 lab=VSS}
