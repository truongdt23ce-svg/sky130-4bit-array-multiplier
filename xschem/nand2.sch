v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {NAND2 - static CMOS} 60 -80 0 0 0.45 0.45 {}
T {Parallel PMOS; series NMOS. Wp=Wn=2 um, L=0.15 um.} 60 -35 0 0 0.22 0.22 {}
C {ipin.sym} 50 80 0 0 {name=p1 lab=A}
C {ipin.sym} 50 135 0 0 {name=p2 lab=B}
C {opin.sym} 50 190 0 0 {name=p3 lab=Y}
C {iopin.sym} 50 245 0 0 {name=p4 lab=VDD}
C {iopin.sym} 50 300 0 0 {name=p5 lab=VSS}
C {pfet_sky130.sym} 300 170 0 0 {name=XP0 W=2 L=0.15}
C {pfet_sky130.sym} 650 170 0 0 {name=XP1 W=2 L=0.15}
C {nfet_sky130.sym} 470 430 0 0 {name=XN0 W=2 L=0.15}
C {nfet_sky130.sym} 470 610 0 0 {name=XN1 W=2 L=0.15}
N 320 130 320 70 {lab=VDD}
N 320 70 670 70 {lab=VDD}
N 670 70 670 130 {lab=VDD}
N 320 210 320 300 {lab=Y}
N 320 300 670 300 {lab=Y}
N 670 210 670 300 {lab=Y}
N 490 300 490 390 {lab=Y}
N 490 470 490 570 {lab=N}
N 490 650 490 720 {lab=VSS}
N 490 300 850 300 {lab=Y}
C {label.sym} 320 70 0 0 {name=l1 lab=VDD}
C {label.sym} 490 720 0 0 {name=l2 lab=VSS}
C {label.sym} 850 300 0 0 {name=l3 lab=Y}
N 260 170 180 170 {lab=A}
C {label.sym} 180 170 0 0 {name=l4 lab=A}
N 610 170 530 170 {lab=B}
C {label.sym} 530 170 0 0 {name=l5 lab=B}
N 430 430 350 430 {lab=A}
C {label.sym} 350 430 0 0 {name=l6 lab=A}
N 430 610 350 610 {lab=B}
C {label.sym} 350 610 0 0 {name=l7 lab=B}
N 360 170 460 170 {lab=VDD}
C {label.sym} 460 170 0 0 {name=l8 lab=VDD}
N 710 170 810 170 {lab=VDD}
C {label.sym} 810 170 0 0 {name=l9 lab=VDD}
N 530 430 630 430 {lab=VSS}
C {label.sym} 630 430 0 0 {name=l10 lab=VSS}
N 530 610 630 610 {lab=VSS}
C {label.sym} 630 610 0 0 {name=l11 lab=VSS}
C {label.sym} 490 520 0 0 {name=l12 lab=N}
