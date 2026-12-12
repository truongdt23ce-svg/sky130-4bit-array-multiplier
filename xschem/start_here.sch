v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {4-bit Array Multiplier - CMOS hierarchy} 60 -80 0 0 0.45 0.45 {}
T {Select XMULT and press e. Or open fa.sch / nand2.sch directly to inspect MOS devices.} 60 -35 0 0 0.22 0.22 {}
C {ipin.sym} 50 80 0 0 {name=p1 lab=A0}
C {ipin.sym} 50 135 0 0 {name=p2 lab=A1}
C {ipin.sym} 50 190 0 0 {name=p3 lab=A2}
C {ipin.sym} 50 245 0 0 {name=p4 lab=A3}
C {ipin.sym} 50 300 0 0 {name=p5 lab=B0}
C {ipin.sym} 50 355 0 0 {name=p6 lab=B1}
C {ipin.sym} 50 410 0 0 {name=p7 lab=B2}
C {ipin.sym} 50 465 0 0 {name=p8 lab=B3}
C {opin.sym} 50 520 0 0 {name=p9 lab=P0}
C {opin.sym} 50 575 0 0 {name=p10 lab=P1}
C {opin.sym} 50 630 0 0 {name=p11 lab=P2}
C {opin.sym} 50 685 0 0 {name=p12 lab=P3}
C {opin.sym} 50 740 0 0 {name=p13 lab=P4}
C {opin.sym} 50 795 0 0 {name=p14 lab=P5}
C {opin.sym} 50 850 0 0 {name=p15 lab=P6}
C {opin.sym} 50 905 0 0 {name=p16 lab=P7}
C {iopin.sym} 50 960 0 0 {name=p17 lab=VDD}
C {iopin.sym} 50 1015 0 0 {name=p18 lab=VSS}
C {array_multiplier_4bit.sym} 500 400 0 0 {name=XMULT}
N 400 260.0 335 260.0 {lab=A0}
C {label.sym} 335 260.0 0 0 {name=l1 lab=A0}
N 400 300.0 335 300.0 {lab=A1}
C {label.sym} 335 300.0 0 0 {name=l2 lab=A1}
N 400 340.0 335 340.0 {lab=A2}
C {label.sym} 335 340.0 0 0 {name=l3 lab=A2}
N 400 380.0 335 380.0 {lab=A3}
C {label.sym} 335 380.0 0 0 {name=l4 lab=A3}
N 400 420.0 335 420.0 {lab=B0}
C {label.sym} 335 420.0 0 0 {name=l5 lab=B0}
N 400 460.0 335 460.0 {lab=B1}
C {label.sym} 335 460.0 0 0 {name=l6 lab=B1}
N 400 500.0 335 500.0 {lab=B2}
C {label.sym} 335 500.0 0 0 {name=l7 lab=B2}
N 400 540.0 335 540.0 {lab=B3}
C {label.sym} 335 540.0 0 0 {name=l8 lab=B3}
N 600 260.0 665 260.0 {lab=P0}
C {label.sym} 665 260.0 0 0 {name=l9 lab=P0}
N 600 300.0 665 300.0 {lab=P1}
C {label.sym} 665 300.0 0 0 {name=l10 lab=P1}
N 600 340.0 665 340.0 {lab=P2}
C {label.sym} 665 340.0 0 0 {name=l11 lab=P2}
N 600 380.0 665 380.0 {lab=P3}
C {label.sym} 665 380.0 0 0 {name=l12 lab=P3}
N 600 420.0 665 420.0 {lab=P4}
C {label.sym} 665 420.0 0 0 {name=l13 lab=P4}
N 600 460.0 665 460.0 {lab=P5}
C {label.sym} 665 460.0 0 0 {name=l14 lab=P5}
N 600 500.0 665 500.0 {lab=P6}
C {label.sym} 665 500.0 0 0 {name=l15 lab=P6}
N 600 540.0 665 540.0 {lab=P7}
C {label.sym} 665 540.0 0 0 {name=l16 lab=P7}
N 500 210 500 180 {lab=VDD}
C {label.sym} 500 180 0 0 {name=l17 lab=VDD}
N 500 590 500 620 {lab=VSS}
C {label.sym} 500 620 0 0 {name=l18 lab=VSS}
T {Signal labels connect nets with identical names.} 100 850 0 0 0.25 0.25 {}
T {VDD / VSS are explicit ports. This page is for browsing, not a simulation testbench.} 100 900 0 0 0.25 0.25 {}
