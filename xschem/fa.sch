v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {FA - hierarchical CMOS} 60 -80 0 0 0.45 0.45 {}
T {Select a block and press e to inspect its circuit. Ctrl+e returns. Same labels are electrically connected.} 60 -35 0 0 0.22 0.22 {}
C {ipin.sym} 50 80 0 0 {name=p1 lab=A}
C {ipin.sym} 50 135 0 0 {name=p2 lab=B}
C {ipin.sym} 50 190 0 0 {name=p3 lab=CI}
C {opin.sym} 50 245 0 0 {name=p4 lab=S}
C {opin.sym} 50 300 0 0 {name=p5 lab=CO}
C {iopin.sym} 50 355 0 0 {name=p6 lab=VDD}
C {iopin.sym} 50 410 0 0 {name=p7 lab=VSS}
C {xor2.sym} 350 200 0 0 {name=X0}
N 250 180.0 185 180.0 {lab=A}
C {label.sym} 185 180.0 0 0 {name=l1 lab=A}
N 250 220.0 185 220.0 {lab=B}
C {label.sym} 185 220.0 0 0 {name=l2 lab=B}
N 450 200.0 515 200.0 {lab=X}
C {label.sym} 515 200.0 0 0 {name=l3 lab=X}
N 350 100 350 70 {lab=VDD}
C {label.sym} 350 70 0 0 {name=l4 lab=VDD}
N 350 300 350 330 {lab=VSS}
C {label.sym} 350 330 0 0 {name=l5 lab=VSS}
C {xor2.sym} 850 200 0 0 {name=X1}
N 750 180.0 685 180.0 {lab=X}
C {label.sym} 685 180.0 0 0 {name=l6 lab=X}
N 750 220.0 685 220.0 {lab=CI}
C {label.sym} 685 220.0 0 0 {name=l7 lab=CI}
N 950 200.0 1015 200.0 {lab=S}
C {label.sym} 1015 200.0 0 0 {name=l8 lab=S}
N 850 100 850 70 {lab=VDD}
C {label.sym} 850 70 0 0 {name=l9 lab=VDD}
N 850 300 850 330 {lab=VSS}
C {label.sym} 850 330 0 0 {name=l10 lab=VSS}
C {nand2.sym} 350 650 0 0 {name=X2}
N 250 630.0 185 630.0 {lab=A}
C {label.sym} 185 630.0 0 0 {name=l11 lab=A}
N 250 670.0 185 670.0 {lab=B}
C {label.sym} 185 670.0 0 0 {name=l12 lab=B}
N 450 650.0 515 650.0 {lab=NG}
C {label.sym} 515 650.0 0 0 {name=l13 lab=NG}
N 350 550 350 520 {lab=VDD}
C {label.sym} 350 520 0 0 {name=l14 lab=VDD}
N 350 750 350 780 {lab=VSS}
C {label.sym} 350 780 0 0 {name=l15 lab=VSS}
C {nand2.sym} 850 650 0 0 {name=X3}
N 750 630.0 685 630.0 {lab=X}
C {label.sym} 685 630.0 0 0 {name=l16 lab=X}
N 750 670.0 685 670.0 {lab=CI}
C {label.sym} 685 670.0 0 0 {name=l17 lab=CI}
N 950 650.0 1015 650.0 {lab=NT}
C {label.sym} 1015 650.0 0 0 {name=l18 lab=NT}
N 850 550 850 520 {lab=VDD}
C {label.sym} 850 520 0 0 {name=l19 lab=VDD}
N 850 750 850 780 {lab=VSS}
C {label.sym} 850 780 0 0 {name=l20 lab=VSS}
C {nand2.sym} 1350 650 0 0 {name=X4}
N 1250 630.0 1185 630.0 {lab=NG}
C {label.sym} 1185 630.0 0 0 {name=l21 lab=NG}
N 1250 670.0 1185 670.0 {lab=NT}
C {label.sym} 1185 670.0 0 0 {name=l22 lab=NT}
N 1450 650.0 1515 650.0 {lab=CO}
C {label.sym} 1515 650.0 0 0 {name=l23 lab=CO}
N 1350 550 1350 520 {lab=VDD}
C {label.sym} 1350 520 0 0 {name=l24 lab=VDD}
N 1350 750 1350 780 {lab=VSS}
C {label.sym} 1350 780 0 0 {name=l25 lab=VSS}
