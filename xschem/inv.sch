v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {INV - static CMOS} 60 -80 0 0 0.45 0.45 {}
T {PMOS W=2, NMOS W=1, L=0.15 um; explicit body ties.} 60 -35 0 0 0.22 0.22 {}
C {ipin.sym} 50 80 0 0 {name=p1 lab=A}
C {opin.sym} 50 135 0 0 {name=p2 lab=Y}
C {iopin.sym} 50 190 0 0 {name=p3 lab=VDD}
C {iopin.sym} 50 245 0 0 {name=p4 lab=VSS}
C {pfet_sky130.sym} 320 170 0 0 {name=XP W=2 L=0.15}
C {nfet_sky130.sym} 320 410 0 0 {name=XN W=1 L=0.15}
N 340 130 340 70 {lab=VDD}
N 340 210 340 370 {lab=Y}
N 340 450 340 510 {lab=VSS}
N 280 170 210 170 {lab=A}
N 210 170 210 410 {lab=A}
N 210 410 280 410 {lab=A}
N 340 290 600 290 {lab=Y}
C {label.sym} 340 70 0 0 {name=l1 lab=VDD}
C {label.sym} 340 510 0 0 {name=l2 lab=VSS}
C {label.sym} 210 290 0 0 {name=l3 lab=A}
C {label.sym} 600 290 0 0 {name=l4 lab=Y}
N 380 170 480 170 {lab=VDD}
C {label.sym} 480 170 0 0 {name=l5 lab=VDD}
N 380 410 480 410 {lab=VSS}
C {label.sym} 480 410 0 0 {name=l6 lab=VSS}
