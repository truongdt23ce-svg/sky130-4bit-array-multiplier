v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {Project 13 - unsigned 4 x 4 array multiplier} 60 -80 0 0 0.45 0.45 {}
T {16 AND2 + 4 HA + 8 FA. Label-connected hierarchy; no registers/sources/loads in this core.} 60 -35 0 0 0.22 0.22 {}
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
T {PARTIAL PRODUCTS  pp[row][bit] = B[row] AND A[bit]} 330 10 0 0 0.32 0.32 {}
C {and2.sym} 420 200 0 0 {name=XPP00}
N 320 180.0 255 180.0 {lab=A0}
C {label.sym} 255 180.0 0 0 {name=l1 lab=A0}
N 320 220.0 255 220.0 {lab=B0}
C {label.sym} 255 220.0 0 0 {name=l2 lab=B0}
N 520 200.0 585 200.0 {lab=P0}
C {label.sym} 585 200.0 0 0 {name=l3 lab=P0}
N 420 100 420 70 {lab=VDD}
C {label.sym} 420 70 0 0 {name=l4 lab=VDD}
N 420 300 420 330 {lab=VSS}
C {label.sym} 420 330 0 0 {name=l5 lab=VSS}
C {and2.sym} 790 200 0 0 {name=XPP01}
N 690 180.0 625 180.0 {lab=A1}
C {label.sym} 625 180.0 0 0 {name=l6 lab=A1}
N 690 220.0 625 220.0 {lab=B0}
C {label.sym} 625 220.0 0 0 {name=l7 lab=B0}
N 890 200.0 955 200.0 {lab=PP_0_1}
C {label.sym} 955 200.0 0 0 {name=l8 lab=PP_0_1}
N 790 100 790 70 {lab=VDD}
C {label.sym} 790 70 0 0 {name=l9 lab=VDD}
N 790 300 790 330 {lab=VSS}
C {label.sym} 790 330 0 0 {name=l10 lab=VSS}
C {and2.sym} 1160 200 0 0 {name=XPP02}
N 1060 180.0 995 180.0 {lab=A2}
C {label.sym} 995 180.0 0 0 {name=l11 lab=A2}
N 1060 220.0 995 220.0 {lab=B0}
C {label.sym} 995 220.0 0 0 {name=l12 lab=B0}
N 1260 200.0 1325 200.0 {lab=PP_0_2}
C {label.sym} 1325 200.0 0 0 {name=l13 lab=PP_0_2}
N 1160 100 1160 70 {lab=VDD}
C {label.sym} 1160 70 0 0 {name=l14 lab=VDD}
N 1160 300 1160 330 {lab=VSS}
C {label.sym} 1160 330 0 0 {name=l15 lab=VSS}
C {and2.sym} 1530 200 0 0 {name=XPP03}
N 1430 180.0 1365 180.0 {lab=A3}
C {label.sym} 1365 180.0 0 0 {name=l16 lab=A3}
N 1430 220.0 1365 220.0 {lab=B0}
C {label.sym} 1365 220.0 0 0 {name=l17 lab=B0}
N 1630 200.0 1695 200.0 {lab=PP_0_3}
C {label.sym} 1695 200.0 0 0 {name=l18 lab=PP_0_3}
N 1530 100 1530 70 {lab=VDD}
C {label.sym} 1530 70 0 0 {name=l19 lab=VDD}
N 1530 300 1530 330 {lab=VSS}
C {label.sym} 1530 330 0 0 {name=l20 lab=VSS}
C {and2.sym} 420 500 0 0 {name=XPP10}
N 320 480.0 255 480.0 {lab=A0}
C {label.sym} 255 480.0 0 0 {name=l21 lab=A0}
N 320 520.0 255 520.0 {lab=B1}
C {label.sym} 255 520.0 0 0 {name=l22 lab=B1}
N 520 500.0 585 500.0 {lab=PP_1_0}
C {label.sym} 585 500.0 0 0 {name=l23 lab=PP_1_0}
N 420 400 420 370 {lab=VDD}
C {label.sym} 420 370 0 0 {name=l24 lab=VDD}
N 420 600 420 630 {lab=VSS}
C {label.sym} 420 630 0 0 {name=l25 lab=VSS}
C {and2.sym} 790 500 0 0 {name=XPP11}
N 690 480.0 625 480.0 {lab=A1}
C {label.sym} 625 480.0 0 0 {name=l26 lab=A1}
N 690 520.0 625 520.0 {lab=B1}
C {label.sym} 625 520.0 0 0 {name=l27 lab=B1}
N 890 500.0 955 500.0 {lab=PP_1_1}
C {label.sym} 955 500.0 0 0 {name=l28 lab=PP_1_1}
N 790 400 790 370 {lab=VDD}
C {label.sym} 790 370 0 0 {name=l29 lab=VDD}
N 790 600 790 630 {lab=VSS}
C {label.sym} 790 630 0 0 {name=l30 lab=VSS}
C {and2.sym} 1160 500 0 0 {name=XPP12}
N 1060 480.0 995 480.0 {lab=A2}
C {label.sym} 995 480.0 0 0 {name=l31 lab=A2}
N 1060 520.0 995 520.0 {lab=B1}
C {label.sym} 995 520.0 0 0 {name=l32 lab=B1}
N 1260 500.0 1325 500.0 {lab=PP_1_2}
C {label.sym} 1325 500.0 0 0 {name=l33 lab=PP_1_2}
N 1160 400 1160 370 {lab=VDD}
C {label.sym} 1160 370 0 0 {name=l34 lab=VDD}
N 1160 600 1160 630 {lab=VSS}
C {label.sym} 1160 630 0 0 {name=l35 lab=VSS}
C {and2.sym} 1530 500 0 0 {name=XPP13}
N 1430 480.0 1365 480.0 {lab=A3}
C {label.sym} 1365 480.0 0 0 {name=l36 lab=A3}
N 1430 520.0 1365 520.0 {lab=B1}
C {label.sym} 1365 520.0 0 0 {name=l37 lab=B1}
N 1630 500.0 1695 500.0 {lab=PP_1_3}
C {label.sym} 1695 500.0 0 0 {name=l38 lab=PP_1_3}
N 1530 400 1530 370 {lab=VDD}
C {label.sym} 1530 370 0 0 {name=l39 lab=VDD}
N 1530 600 1530 630 {lab=VSS}
C {label.sym} 1530 630 0 0 {name=l40 lab=VSS}
C {and2.sym} 420 800 0 0 {name=XPP20}
N 320 780.0 255 780.0 {lab=A0}
C {label.sym} 255 780.0 0 0 {name=l41 lab=A0}
N 320 820.0 255 820.0 {lab=B2}
C {label.sym} 255 820.0 0 0 {name=l42 lab=B2}
N 520 800.0 585 800.0 {lab=PP_2_0}
C {label.sym} 585 800.0 0 0 {name=l43 lab=PP_2_0}
N 420 700 420 670 {lab=VDD}
C {label.sym} 420 670 0 0 {name=l44 lab=VDD}
N 420 900 420 930 {lab=VSS}
C {label.sym} 420 930 0 0 {name=l45 lab=VSS}
C {and2.sym} 790 800 0 0 {name=XPP21}
N 690 780.0 625 780.0 {lab=A1}
C {label.sym} 625 780.0 0 0 {name=l46 lab=A1}
N 690 820.0 625 820.0 {lab=B2}
C {label.sym} 625 820.0 0 0 {name=l47 lab=B2}
N 890 800.0 955 800.0 {lab=PP_2_1}
C {label.sym} 955 800.0 0 0 {name=l48 lab=PP_2_1}
N 790 700 790 670 {lab=VDD}
C {label.sym} 790 670 0 0 {name=l49 lab=VDD}
N 790 900 790 930 {lab=VSS}
C {label.sym} 790 930 0 0 {name=l50 lab=VSS}
C {and2.sym} 1160 800 0 0 {name=XPP22}
N 1060 780.0 995 780.0 {lab=A2}
C {label.sym} 995 780.0 0 0 {name=l51 lab=A2}
N 1060 820.0 995 820.0 {lab=B2}
C {label.sym} 995 820.0 0 0 {name=l52 lab=B2}
N 1260 800.0 1325 800.0 {lab=PP_2_2}
C {label.sym} 1325 800.0 0 0 {name=l53 lab=PP_2_2}
N 1160 700 1160 670 {lab=VDD}
C {label.sym} 1160 670 0 0 {name=l54 lab=VDD}
N 1160 900 1160 930 {lab=VSS}
C {label.sym} 1160 930 0 0 {name=l55 lab=VSS}
C {and2.sym} 1530 800 0 0 {name=XPP23}
N 1430 780.0 1365 780.0 {lab=A3}
C {label.sym} 1365 780.0 0 0 {name=l56 lab=A3}
N 1430 820.0 1365 820.0 {lab=B2}
C {label.sym} 1365 820.0 0 0 {name=l57 lab=B2}
N 1630 800.0 1695 800.0 {lab=PP_2_3}
C {label.sym} 1695 800.0 0 0 {name=l58 lab=PP_2_3}
N 1530 700 1530 670 {lab=VDD}
C {label.sym} 1530 670 0 0 {name=l59 lab=VDD}
N 1530 900 1530 930 {lab=VSS}
C {label.sym} 1530 930 0 0 {name=l60 lab=VSS}
C {and2.sym} 420 1100 0 0 {name=XPP30}
N 320 1080.0 255 1080.0 {lab=A0}
C {label.sym} 255 1080.0 0 0 {name=l61 lab=A0}
N 320 1120.0 255 1120.0 {lab=B3}
C {label.sym} 255 1120.0 0 0 {name=l62 lab=B3}
N 520 1100.0 585 1100.0 {lab=PP_3_0}
C {label.sym} 585 1100.0 0 0 {name=l63 lab=PP_3_0}
N 420 1000 420 970 {lab=VDD}
C {label.sym} 420 970 0 0 {name=l64 lab=VDD}
N 420 1200 420 1230 {lab=VSS}
C {label.sym} 420 1230 0 0 {name=l65 lab=VSS}
C {and2.sym} 790 1100 0 0 {name=XPP31}
N 690 1080.0 625 1080.0 {lab=A1}
C {label.sym} 625 1080.0 0 0 {name=l66 lab=A1}
N 690 1120.0 625 1120.0 {lab=B3}
C {label.sym} 625 1120.0 0 0 {name=l67 lab=B3}
N 890 1100.0 955 1100.0 {lab=PP_3_1}
C {label.sym} 955 1100.0 0 0 {name=l68 lab=PP_3_1}
N 790 1000 790 970 {lab=VDD}
C {label.sym} 790 970 0 0 {name=l69 lab=VDD}
N 790 1200 790 1230 {lab=VSS}
C {label.sym} 790 1230 0 0 {name=l70 lab=VSS}
C {and2.sym} 1160 1100 0 0 {name=XPP32}
N 1060 1080.0 995 1080.0 {lab=A2}
C {label.sym} 995 1080.0 0 0 {name=l71 lab=A2}
N 1060 1120.0 995 1120.0 {lab=B3}
C {label.sym} 995 1120.0 0 0 {name=l72 lab=B3}
N 1260 1100.0 1325 1100.0 {lab=PP_3_2}
C {label.sym} 1325 1100.0 0 0 {name=l73 lab=PP_3_2}
N 1160 1000 1160 970 {lab=VDD}
C {label.sym} 1160 970 0 0 {name=l74 lab=VDD}
N 1160 1200 1160 1230 {lab=VSS}
C {label.sym} 1160 1230 0 0 {name=l75 lab=VSS}
C {and2.sym} 1530 1100 0 0 {name=XPP33}
N 1430 1080.0 1365 1080.0 {lab=A3}
C {label.sym} 1365 1080.0 0 0 {name=l76 lab=A3}
N 1430 1120.0 1365 1120.0 {lab=B3}
C {label.sym} 1365 1120.0 0 0 {name=l77 lab=B3}
N 1630 1100.0 1695 1100.0 {lab=PP_3_3}
C {label.sym} 1695 1100.0 0 0 {name=l78 lab=PP_3_3}
N 1530 1000 1530 970 {lab=VDD}
C {label.sym} 1530 970 0 0 {name=l79 lab=VDD}
N 1530 1200 1530 1230 {lab=VSS}
C {label.sym} 1530 1230 0 0 {name=l80 lab=VSS}
T {CARRY-SAVE REDUCTION: rows 1 and 2} 330 1320 0 0 0.32 0.32 {}
C {ha.sym} 420 1500 0 0 {name=Xha_10}
N 320 1480.0 255 1480.0 {lab=PP_0_1}
C {label.sym} 255 1480.0 0 0 {name=l81 lab=PP_0_1}
N 320 1520.0 255 1520.0 {lab=PP_1_0}
C {label.sym} 255 1520.0 0 0 {name=l82 lab=PP_1_0}
N 520 1480.0 585 1480.0 {lab=P1}
C {label.sym} 585 1480.0 0 0 {name=l83 lab=P1}
N 520 1520.0 585 1520.0 {lab=C1_0}
C {label.sym} 585 1520.0 0 0 {name=l84 lab=C1_0}
N 420 1400 420 1370 {lab=VDD}
C {label.sym} 420 1370 0 0 {name=l85 lab=VDD}
N 420 1600 420 1630 {lab=VSS}
C {label.sym} 420 1630 0 0 {name=l86 lab=VSS}
C {fa.sym} 790 1500 0 0 {name=Xfa_11}
N 690 1460.0 625 1460.0 {lab=PP_0_2}
C {label.sym} 625 1460.0 0 0 {name=l87 lab=PP_0_2}
N 690 1500.0 625 1500.0 {lab=PP_1_1}
C {label.sym} 625 1500.0 0 0 {name=l88 lab=PP_1_1}
N 690 1540.0 625 1540.0 {lab=PP_2_0}
C {label.sym} 625 1540.0 0 0 {name=l89 lab=PP_2_0}
N 890 1480.0 955 1480.0 {lab=S1_0}
C {label.sym} 955 1480.0 0 0 {name=l90 lab=S1_0}
N 890 1520.0 955 1520.0 {lab=C1_1}
C {label.sym} 955 1520.0 0 0 {name=l91 lab=C1_1}
N 790 1400 790 1370 {lab=VDD}
C {label.sym} 790 1370 0 0 {name=l92 lab=VDD}
N 790 1600 790 1630 {lab=VSS}
C {label.sym} 790 1630 0 0 {name=l93 lab=VSS}
C {fa.sym} 1160 1500 0 0 {name=Xfa_12}
N 1060 1460.0 995 1460.0 {lab=PP_0_3}
C {label.sym} 995 1460.0 0 0 {name=l94 lab=PP_0_3}
N 1060 1500.0 995 1500.0 {lab=PP_1_2}
C {label.sym} 995 1500.0 0 0 {name=l95 lab=PP_1_2}
N 1060 1540.0 995 1540.0 {lab=PP_2_1}
C {label.sym} 995 1540.0 0 0 {name=l96 lab=PP_2_1}
N 1260 1480.0 1325 1480.0 {lab=S1_1}
C {label.sym} 1325 1480.0 0 0 {name=l97 lab=S1_1}
N 1260 1520.0 1325 1520.0 {lab=C1_2}
C {label.sym} 1325 1520.0 0 0 {name=l98 lab=C1_2}
N 1160 1400 1160 1370 {lab=VDD}
C {label.sym} 1160 1370 0 0 {name=l99 lab=VDD}
N 1160 1600 1160 1630 {lab=VSS}
C {label.sym} 1160 1630 0 0 {name=l100 lab=VSS}
C {ha.sym} 1530 1500 0 0 {name=Xha_13}
N 1430 1480.0 1365 1480.0 {lab=PP_1_3}
C {label.sym} 1365 1480.0 0 0 {name=l101 lab=PP_1_3}
N 1430 1520.0 1365 1520.0 {lab=PP_2_2}
C {label.sym} 1365 1520.0 0 0 {name=l102 lab=PP_2_2}
N 1630 1480.0 1695 1480.0 {lab=S1_2}
C {label.sym} 1695 1480.0 0 0 {name=l103 lab=S1_2}
N 1630 1520.0 1695 1520.0 {lab=C1_3}
C {label.sym} 1695 1520.0 0 0 {name=l104 lab=C1_3}
N 1530 1400 1530 1370 {lab=VDD}
C {label.sym} 1530 1370 0 0 {name=l105 lab=VDD}
N 1530 1600 1530 1630 {lab=VSS}
C {label.sym} 1530 1630 0 0 {name=l106 lab=VSS}
C {ha.sym} 420 1850 0 0 {name=Xha_20}
N 320 1830.0 255 1830.0 {lab=S1_0}
C {label.sym} 255 1830.0 0 0 {name=l107 lab=S1_0}
N 320 1870.0 255 1870.0 {lab=C1_0}
C {label.sym} 255 1870.0 0 0 {name=l108 lab=C1_0}
N 520 1830.0 585 1830.0 {lab=P2}
C {label.sym} 585 1830.0 0 0 {name=l109 lab=P2}
N 520 1870.0 585 1870.0 {lab=C2_0}
C {label.sym} 585 1870.0 0 0 {name=l110 lab=C2_0}
N 420 1750 420 1720 {lab=VDD}
C {label.sym} 420 1720 0 0 {name=l111 lab=VDD}
N 420 1950 420 1980 {lab=VSS}
C {label.sym} 420 1980 0 0 {name=l112 lab=VSS}
C {fa.sym} 790 1850 0 0 {name=Xfa_21}
N 690 1810.0 625 1810.0 {lab=S1_1}
C {label.sym} 625 1810.0 0 0 {name=l113 lab=S1_1}
N 690 1850.0 625 1850.0 {lab=C1_1}
C {label.sym} 625 1850.0 0 0 {name=l114 lab=C1_1}
N 690 1890.0 625 1890.0 {lab=PP_3_0}
C {label.sym} 625 1890.0 0 0 {name=l115 lab=PP_3_0}
N 890 1830.0 955 1830.0 {lab=S2_0}
C {label.sym} 955 1830.0 0 0 {name=l116 lab=S2_0}
N 890 1870.0 955 1870.0 {lab=C2_1}
C {label.sym} 955 1870.0 0 0 {name=l117 lab=C2_1}
N 790 1750 790 1720 {lab=VDD}
C {label.sym} 790 1720 0 0 {name=l118 lab=VDD}
N 790 1950 790 1980 {lab=VSS}
C {label.sym} 790 1980 0 0 {name=l119 lab=VSS}
C {fa.sym} 1160 1850 0 0 {name=Xfa_22}
N 1060 1810.0 995 1810.0 {lab=S1_2}
C {label.sym} 995 1810.0 0 0 {name=l120 lab=S1_2}
N 1060 1850.0 995 1850.0 {lab=C1_2}
C {label.sym} 995 1850.0 0 0 {name=l121 lab=C1_2}
N 1060 1890.0 995 1890.0 {lab=PP_3_1}
C {label.sym} 995 1890.0 0 0 {name=l122 lab=PP_3_1}
N 1260 1830.0 1325 1830.0 {lab=S2_1}
C {label.sym} 1325 1830.0 0 0 {name=l123 lab=S2_1}
N 1260 1870.0 1325 1870.0 {lab=C2_2}
C {label.sym} 1325 1870.0 0 0 {name=l124 lab=C2_2}
N 1160 1750 1160 1720 {lab=VDD}
C {label.sym} 1160 1720 0 0 {name=l125 lab=VDD}
N 1160 1950 1160 1980 {lab=VSS}
C {label.sym} 1160 1980 0 0 {name=l126 lab=VSS}
C {fa.sym} 1530 1850 0 0 {name=Xfa_23}
N 1430 1810.0 1365 1810.0 {lab=PP_2_3}
C {label.sym} 1365 1810.0 0 0 {name=l127 lab=PP_2_3}
N 1430 1850.0 1365 1850.0 {lab=C1_3}
C {label.sym} 1365 1850.0 0 0 {name=l128 lab=C1_3}
N 1430 1890.0 1365 1890.0 {lab=PP_3_2}
C {label.sym} 1365 1890.0 0 0 {name=l129 lab=PP_3_2}
N 1630 1830.0 1695 1830.0 {lab=S2_2}
C {label.sym} 1695 1830.0 0 0 {name=l130 lab=S2_2}
N 1630 1870.0 1695 1870.0 {lab=C2_3}
C {label.sym} 1695 1870.0 0 0 {name=l131 lab=C2_3}
N 1530 1750 1530 1720 {lab=VDD}
C {label.sym} 1530 1720 0 0 {name=l132 lab=VDD}
N 1530 1950 1530 1980 {lab=VSS}
C {label.sym} 1530 1980 0 0 {name=l133 lab=VSS}
T {FINAL CARRY-PROPAGATION ROW} 330 2020 0 0 0.32 0.32 {}
C {ha.sym} 420 2200 0 0 {name=Xha_30}
N 320 2180.0 255 2180.0 {lab=S2_0}
C {label.sym} 255 2180.0 0 0 {name=l134 lab=S2_0}
N 320 2220.0 255 2220.0 {lab=C2_0}
C {label.sym} 255 2220.0 0 0 {name=l135 lab=C2_0}
N 520 2180.0 585 2180.0 {lab=P3}
C {label.sym} 585 2180.0 0 0 {name=l136 lab=P3}
N 520 2220.0 585 2220.0 {lab=C3_0}
C {label.sym} 585 2220.0 0 0 {name=l137 lab=C3_0}
N 420 2100 420 2070 {lab=VDD}
C {label.sym} 420 2070 0 0 {name=l138 lab=VDD}
N 420 2300 420 2330 {lab=VSS}
C {label.sym} 420 2330 0 0 {name=l139 lab=VSS}
C {fa.sym} 790 2200 0 0 {name=Xfa_31}
N 690 2160.0 625 2160.0 {lab=S2_1}
C {label.sym} 625 2160.0 0 0 {name=l140 lab=S2_1}
N 690 2200.0 625 2200.0 {lab=C2_1}
C {label.sym} 625 2200.0 0 0 {name=l141 lab=C2_1}
N 690 2240.0 625 2240.0 {lab=C3_0}
C {label.sym} 625 2240.0 0 0 {name=l142 lab=C3_0}
N 890 2180.0 955 2180.0 {lab=P4}
C {label.sym} 955 2180.0 0 0 {name=l143 lab=P4}
N 890 2220.0 955 2220.0 {lab=C3_1}
C {label.sym} 955 2220.0 0 0 {name=l144 lab=C3_1}
N 790 2100 790 2070 {lab=VDD}
C {label.sym} 790 2070 0 0 {name=l145 lab=VDD}
N 790 2300 790 2330 {lab=VSS}
C {label.sym} 790 2330 0 0 {name=l146 lab=VSS}
C {fa.sym} 1160 2200 0 0 {name=Xfa_32}
N 1060 2160.0 995 2160.0 {lab=S2_2}
C {label.sym} 995 2160.0 0 0 {name=l147 lab=S2_2}
N 1060 2200.0 995 2200.0 {lab=C2_2}
C {label.sym} 995 2200.0 0 0 {name=l148 lab=C2_2}
N 1060 2240.0 995 2240.0 {lab=C3_1}
C {label.sym} 995 2240.0 0 0 {name=l149 lab=C3_1}
N 1260 2180.0 1325 2180.0 {lab=P5}
C {label.sym} 1325 2180.0 0 0 {name=l150 lab=P5}
N 1260 2220.0 1325 2220.0 {lab=C3_2}
C {label.sym} 1325 2220.0 0 0 {name=l151 lab=C3_2}
N 1160 2100 1160 2070 {lab=VDD}
C {label.sym} 1160 2070 0 0 {name=l152 lab=VDD}
N 1160 2300 1160 2330 {lab=VSS}
C {label.sym} 1160 2330 0 0 {name=l153 lab=VSS}
C {fa.sym} 1530 2200 0 0 {name=Xfa_33}
N 1430 2160.0 1365 2160.0 {lab=PP_3_3}
C {label.sym} 1365 2160.0 0 0 {name=l154 lab=PP_3_3}
N 1430 2200.0 1365 2200.0 {lab=C2_3}
C {label.sym} 1365 2200.0 0 0 {name=l155 lab=C2_3}
N 1430 2240.0 1365 2240.0 {lab=C3_2}
C {label.sym} 1365 2240.0 0 0 {name=l156 lab=C3_2}
N 1630 2180.0 1695 2180.0 {lab=P6}
C {label.sym} 1695 2180.0 0 0 {name=l157 lab=P6}
N 1630 2220.0 1695 2220.0 {lab=P7}
C {label.sym} 1695 2220.0 0 0 {name=l158 lab=P7}
N 1530 2100 1530 2070 {lab=VDD}
C {label.sym} 1530 2070 0 0 {name=l159 lab=VDD}
N 1530 2300 1530 2330 {lab=VSS}
C {label.sym} 1530 2330 0 0 {name=l160 lab=VSS}
