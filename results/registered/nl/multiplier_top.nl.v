module multiplier_top (clk,
    ready_o,
    rst_n,
    valid_i,
    valid_o,
    a,
    b,
    p);
 input clk;
 output ready_o;
 input rst_n;
 input valid_i;
 output valid_o;
 input [3:0] a;
 input [3:0] b;
 output [7:0] p;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire clknet_0_clk;
 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;

 sky130_fd_sc_hd__inv_2 _065_ (.A(net10),
    .Y(_009_));
 sky130_fd_sc_hd__and2_2 _066_ (.A(_009_),
    .B(net9),
    .X(_010_));
 sky130_fd_sc_hd__and2_2 _067_ (.A(net10),
    .B(net9),
    .X(_008_));
 sky130_fd_sc_hd__inv_2 _068_ (.A(_008_),
    .Y(_011_));
 sky130_fd_sc_hd__a32o_1 _069_ (.A1(net5),
    .A2(net1),
    .A3(_008_),
    .B1(_010_),
    .B2(net11),
    .X(_000_));
 sky130_fd_sc_hd__nand2_1 _070_ (.A(net5),
    .B(net2),
    .Y(_012_));
 sky130_fd_sc_hd__a22o_1 _071_ (.A1(net5),
    .A2(net2),
    .B1(net1),
    .B2(net6),
    .X(_013_));
 sky130_fd_sc_hd__and4_1 _072_ (.A(net6),
    .B(net5),
    .C(net2),
    .D(net1),
    .X(_014_));
 sky130_fd_sc_hd__inv_2 _073_ (.A(_014_),
    .Y(_015_));
 sky130_fd_sc_hd__a32o_1 _074_ (.A1(_008_),
    .A2(_013_),
    .A3(_015_),
    .B1(_010_),
    .B2(net12),
    .X(_001_));
 sky130_fd_sc_hd__a22o_1 _075_ (.A1(net3),
    .A2(net5),
    .B1(net2),
    .B2(net6),
    .X(_016_));
 sky130_fd_sc_hd__nand2_1 _076_ (.A(net6),
    .B(net3),
    .Y(_017_));
 sky130_fd_sc_hd__and4_1 _077_ (.A(net6),
    .B(net3),
    .C(net5),
    .D(net2),
    .X(_018_));
 sky130_fd_sc_hd__o21a_1 _078_ (.A1(_012_),
    .A2(_017_),
    .B1(_016_),
    .X(_019_));
 sky130_fd_sc_hd__nand2_1 _079_ (.A(net7),
    .B(net1),
    .Y(_020_));
 sky130_fd_sc_hd__xnor2_1 _080_ (.A(_019_),
    .B(_020_),
    .Y(_021_));
 sky130_fd_sc_hd__or2_1 _081_ (.A(_014_),
    .B(_021_),
    .X(_022_));
 sky130_fd_sc_hd__nand2_1 _082_ (.A(_014_),
    .B(_021_),
    .Y(_023_));
 sky130_fd_sc_hd__a32o_1 _083_ (.A1(_008_),
    .A2(_022_),
    .A3(_023_),
    .B1(_010_),
    .B2(net13),
    .X(_002_));
 sky130_fd_sc_hd__and2_1 _084_ (.A(net8),
    .B(net1),
    .X(_024_));
 sky130_fd_sc_hd__a22o_1 _085_ (.A1(net6),
    .A2(net3),
    .B1(net5),
    .B2(net4),
    .X(_025_));
 sky130_fd_sc_hd__nand4_1 _086_ (.A(net4),
    .B(net6),
    .C(net3),
    .D(net5),
    .Y(_026_));
 sky130_fd_sc_hd__and2_1 _087_ (.A(net7),
    .B(net2),
    .X(_027_));
 sky130_fd_sc_hd__a21o_1 _088_ (.A1(_025_),
    .A2(_026_),
    .B1(_027_),
    .X(_028_));
 sky130_fd_sc_hd__nand3_1 _089_ (.A(_025_),
    .B(_026_),
    .C(_027_),
    .Y(_029_));
 sky130_fd_sc_hd__a31o_1 _090_ (.A1(net7),
    .A2(net1),
    .A3(_016_),
    .B1(_018_),
    .X(_030_));
 sky130_fd_sc_hd__nand3_1 _091_ (.A(_028_),
    .B(_029_),
    .C(_030_),
    .Y(_031_));
 sky130_fd_sc_hd__a21o_1 _092_ (.A1(_028_),
    .A2(_029_),
    .B1(_030_),
    .X(_032_));
 sky130_fd_sc_hd__and3_1 _093_ (.A(_024_),
    .B(_031_),
    .C(_032_),
    .X(_033_));
 sky130_fd_sc_hd__a21oi_1 _094_ (.A1(_031_),
    .A2(_032_),
    .B1(_024_),
    .Y(_034_));
 sky130_fd_sc_hd__o21a_1 _095_ (.A1(_033_),
    .A2(_034_),
    .B1(_023_),
    .X(_035_));
 sky130_fd_sc_hd__or3_1 _096_ (.A(_023_),
    .B(_033_),
    .C(_034_),
    .X(_036_));
 sky130_fd_sc_hd__nand2_1 _097_ (.A(_008_),
    .B(_036_),
    .Y(_037_));
 sky130_fd_sc_hd__a2bb2o_1 _098_ (.A1_N(_035_),
    .A2_N(_037_),
    .B1(net14),
    .B2(_010_),
    .X(_003_));
 sky130_fd_sc_hd__a22o_1 _099_ (.A1(net4),
    .A2(net6),
    .B1(net3),
    .B2(net7),
    .X(_038_));
 sky130_fd_sc_hd__nand2_1 _100_ (.A(net4),
    .B(net7),
    .Y(_039_));
 sky130_fd_sc_hd__o21ai_1 _101_ (.A1(_017_),
    .A2(_039_),
    .B1(_038_),
    .Y(_040_));
 sky130_fd_sc_hd__a21bo_1 _102_ (.A1(_025_),
    .A2(_027_),
    .B1_N(_026_),
    .X(_041_));
 sky130_fd_sc_hd__and2b_1 _103_ (.A_N(_040_),
    .B(_041_),
    .X(_042_));
 sky130_fd_sc_hd__xnor2_1 _104_ (.A(_040_),
    .B(_041_),
    .Y(_043_));
 sky130_fd_sc_hd__nand2_1 _105_ (.A(net8),
    .B(net2),
    .Y(_044_));
 sky130_fd_sc_hd__xor2_1 _106_ (.A(_043_),
    .B(_044_),
    .X(_045_));
 sky130_fd_sc_hd__a21bo_1 _107_ (.A1(_024_),
    .A2(_032_),
    .B1_N(_031_),
    .X(_046_));
 sky130_fd_sc_hd__nand2b_1 _108_ (.A_N(_045_),
    .B(_046_),
    .Y(_047_));
 sky130_fd_sc_hd__xor2_1 _109_ (.A(_045_),
    .B(_046_),
    .X(_048_));
 sky130_fd_sc_hd__nand2_1 _110_ (.A(_036_),
    .B(_048_),
    .Y(_049_));
 sky130_fd_sc_hd__or2_1 _111_ (.A(_036_),
    .B(_048_),
    .X(_050_));
 sky130_fd_sc_hd__a32o_1 _112_ (.A1(_008_),
    .A2(_049_),
    .A3(_050_),
    .B1(_010_),
    .B2(net15),
    .X(_004_));
 sky130_fd_sc_hd__and3_1 _113_ (.A(net4),
    .B(net7),
    .C(_017_),
    .X(_051_));
 sky130_fd_sc_hd__nand2_1 _114_ (.A(net8),
    .B(net3),
    .Y(_052_));
 sky130_fd_sc_hd__xor2_1 _115_ (.A(_051_),
    .B(_052_),
    .X(_053_));
 sky130_fd_sc_hd__a31oi_1 _116_ (.A1(net8),
    .A2(net2),
    .A3(_043_),
    .B1(_042_),
    .Y(_054_));
 sky130_fd_sc_hd__or2_1 _117_ (.A(_053_),
    .B(_054_),
    .X(_055_));
 sky130_fd_sc_hd__xnor2_1 _118_ (.A(_053_),
    .B(_054_),
    .Y(_056_));
 sky130_fd_sc_hd__nand3_1 _119_ (.A(_047_),
    .B(_050_),
    .C(_056_),
    .Y(_057_));
 sky130_fd_sc_hd__a21o_1 _120_ (.A1(_047_),
    .A2(_050_),
    .B1(_056_),
    .X(_058_));
 sky130_fd_sc_hd__a32o_1 _121_ (.A1(_008_),
    .A2(_057_),
    .A3(_058_),
    .B1(_010_),
    .B2(net16),
    .X(_005_));
 sky130_fd_sc_hd__a21oi_1 _122_ (.A1(_017_),
    .A2(_052_),
    .B1(_039_),
    .Y(_059_));
 sky130_fd_sc_hd__a21oi_1 _123_ (.A1(net4),
    .A2(net8),
    .B1(_059_),
    .Y(_060_));
 sky130_fd_sc_hd__a41o_1 _124_ (.A1(net4),
    .A2(net8),
    .A3(net7),
    .A4(net3),
    .B1(_060_),
    .X(_061_));
 sky130_fd_sc_hd__a21oi_1 _125_ (.A1(_055_),
    .A2(_058_),
    .B1(_061_),
    .Y(_062_));
 sky130_fd_sc_hd__a31o_1 _126_ (.A1(_055_),
    .A2(_058_),
    .A3(_061_),
    .B1(_011_),
    .X(_063_));
 sky130_fd_sc_hd__a2bb2o_1 _127_ (.A1_N(_062_),
    .A2_N(_063_),
    .B1(net17),
    .B2(_010_),
    .X(_006_));
 sky130_fd_sc_hd__a31o_1 _128_ (.A1(net4),
    .A2(net8),
    .A3(_059_),
    .B1(_009_),
    .X(_064_));
 sky130_fd_sc_hd__o221a_1 _129_ (.A1(net18),
    .A2(net10),
    .B1(_062_),
    .B2(_064_),
    .C1(net9),
    .X(_007_));
 sky130_fd_sc_hd__dfxtp_1 _130_ (.CLK(clknet_1_1__leaf_clk),
    .D(_000_),
    .Q(net11));
 sky130_fd_sc_hd__dfxtp_1 _131_ (.CLK(clknet_1_1__leaf_clk),
    .D(_001_),
    .Q(net12));
 sky130_fd_sc_hd__dfxtp_1 _132_ (.CLK(clknet_1_1__leaf_clk),
    .D(_002_),
    .Q(net13));
 sky130_fd_sc_hd__dfxtp_1 _133_ (.CLK(clknet_1_1__leaf_clk),
    .D(_003_),
    .Q(net14));
 sky130_fd_sc_hd__dfxtp_1 _134_ (.CLK(clknet_1_0__leaf_clk),
    .D(_004_),
    .Q(net15));
 sky130_fd_sc_hd__dfxtp_1 _135_ (.CLK(clknet_1_0__leaf_clk),
    .D(_005_),
    .Q(net16));
 sky130_fd_sc_hd__dfxtp_1 _136_ (.CLK(clknet_1_0__leaf_clk),
    .D(_006_),
    .Q(net17));
 sky130_fd_sc_hd__dfxtp_1 _137_ (.CLK(clknet_1_0__leaf_clk),
    .D(_007_),
    .Q(net18));
 sky130_fd_sc_hd__dfxtp_1 _138_ (.CLK(clknet_1_1__leaf_clk),
    .D(_008_),
    .Q(net19));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_41 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_42 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_43 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_44 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_45 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_46 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_47 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_48 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_49 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_50 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_51 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_52 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_53 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_54 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_55 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_87 ();
 sky130_fd_sc_hd__dlymetal6s2s_1 input1 (.A(a[0]),
    .X(net1));
 sky130_fd_sc_hd__clkbuf_2 input2 (.A(a[1]),
    .X(net2));
 sky130_fd_sc_hd__clkbuf_2 input3 (.A(a[2]),
    .X(net3));
 sky130_fd_sc_hd__clkbuf_2 input4 (.A(a[3]),
    .X(net4));
 sky130_fd_sc_hd__clkbuf_2 input5 (.A(b[0]),
    .X(net5));
 sky130_fd_sc_hd__clkbuf_2 input6 (.A(b[1]),
    .X(net6));
 sky130_fd_sc_hd__clkbuf_2 input7 (.A(b[2]),
    .X(net7));
 sky130_fd_sc_hd__clkbuf_2 input8 (.A(b[3]),
    .X(net8));
 sky130_fd_sc_hd__clkbuf_1 input9 (.A(rst_n),
    .X(net9));
 sky130_fd_sc_hd__buf_1 input10 (.A(valid_i),
    .X(net10));
 sky130_fd_sc_hd__buf_1 output11 (.A(net11),
    .X(p[0]));
 sky130_fd_sc_hd__buf_1 output12 (.A(net12),
    .X(p[1]));
 sky130_fd_sc_hd__buf_1 output13 (.A(net13),
    .X(p[2]));
 sky130_fd_sc_hd__buf_1 output14 (.A(net14),
    .X(p[3]));
 sky130_fd_sc_hd__buf_1 output15 (.A(net15),
    .X(p[4]));
 sky130_fd_sc_hd__buf_1 output16 (.A(net16),
    .X(p[5]));
 sky130_fd_sc_hd__buf_1 output17 (.A(net17),
    .X(p[6]));
 sky130_fd_sc_hd__buf_1 output18 (.A(net18),
    .X(p[7]));
 sky130_fd_sc_hd__buf_1 output19 (.A(net19),
    .X(valid_o));
 sky130_fd_sc_hd__conb_1 multiplier_top_20 (.HI(net20));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_1_0__leaf_clk));
 sky130_ef_sc_hd__decap_12 FILLER_0_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_0_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_29 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_36 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_43 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_50 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_57 ();
 sky130_fd_sc_hd__decap_8 FILLER_0_64 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_72 ();
 sky130_fd_sc_hd__decap_6 FILLER_0_78 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_0_109 ();
 sky130_ef_sc_hd__decap_12 FILLER_0_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_0_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_1_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_45 ();
 sky130_fd_sc_hd__decap_3 FILLER_1_53 ();
 sky130_fd_sc_hd__decap_8 FILLER_1_57 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_65 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_95 ();
 sky130_fd_sc_hd__decap_4 FILLER_1_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_1_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_1_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_1_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_6 ();
 sky130_fd_sc_hd__decap_8 FILLER_2_18 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_26 ();
 sky130_fd_sc_hd__decap_8 FILLER_2_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_37 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_2_65 ();
 sky130_fd_sc_hd__fill_2 FILLER_2_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_97 ();
 sky130_ef_sc_hd__decap_12 FILLER_2_109 ();
 sky130_fd_sc_hd__decap_6 FILLER_2_121 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_3_39 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_47 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_57 ();
 sky130_fd_sc_hd__decap_4 FILLER_3_69 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_73 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_93 ();
 sky130_fd_sc_hd__decap_6 FILLER_3_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_3_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_3_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_3_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_27 ();
 sky130_fd_sc_hd__decap_6 FILLER_4_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_44 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_56 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_68 ();
 sky130_fd_sc_hd__decap_4 FILLER_4_80 ();
 sky130_fd_sc_hd__fill_2 FILLER_4_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_90 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_102 ();
 sky130_ef_sc_hd__decap_12 FILLER_4_114 ();
 sky130_fd_sc_hd__fill_1 FILLER_4_126 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_3 ();
 sky130_fd_sc_hd__decap_8 FILLER_5_15 ();
 sky130_fd_sc_hd__decap_6 FILLER_5_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_43 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_57 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_69 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_78 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_86 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_95 ();
 sky130_fd_sc_hd__decap_4 FILLER_5_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_5_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_5_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_5_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_37 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_49 ();
 sky130_fd_sc_hd__decap_6 FILLER_6_61 ();
 sky130_fd_sc_hd__fill_1 FILLER_6_67 ();
 sky130_fd_sc_hd__fill_2 FILLER_6_82 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_88 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_100 ();
 sky130_ef_sc_hd__decap_12 FILLER_6_112 ();
 sky130_fd_sc_hd__decap_3 FILLER_6_124 ();
 sky130_fd_sc_hd__decap_6 FILLER_7_7 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_23 ();
 sky130_fd_sc_hd__decap_8 FILLER_7_35 ();
 sky130_fd_sc_hd__decap_3 FILLER_7_43 ();
 sky130_fd_sc_hd__fill_2 FILLER_7_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_69 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_7_100 ();
 sky130_fd_sc_hd__decap_4 FILLER_7_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_8_6 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_24 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_29 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_41 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_45 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_8_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_83 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_85 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_91 ();
 sky130_fd_sc_hd__decap_6 FILLER_8_99 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_105 ();
 sky130_fd_sc_hd__decap_4 FILLER_8_122 ();
 sky130_fd_sc_hd__fill_1 FILLER_8_126 ();
 sky130_ef_sc_hd__decap_12 FILLER_9_28 ();
 sky130_ef_sc_hd__decap_12 FILLER_9_40 ();
 sky130_fd_sc_hd__decap_4 FILLER_9_52 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_65 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_83 ();
 sky130_fd_sc_hd__decap_3 FILLER_9_91 ();
 sky130_fd_sc_hd__fill_2 FILLER_9_110 ();
 sky130_fd_sc_hd__decap_8 FILLER_9_116 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_27 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_10_37 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_51 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_63 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_75 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_10_85 ();
 sky130_fd_sc_hd__decap_8 FILLER_10_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_105 ();
 sky130_fd_sc_hd__decap_4 FILLER_10_122 ();
 sky130_fd_sc_hd__fill_1 FILLER_10_126 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_18 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_30 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_42 ();
 sky130_fd_sc_hd__fill_2 FILLER_11_54 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_57 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_65 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_11_97 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_109 ();
 sky130_fd_sc_hd__decap_8 FILLER_11_113 ();
 sky130_fd_sc_hd__decap_3 FILLER_11_121 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_3 ();
 sky130_fd_sc_hd__fill_1 FILLER_12_11 ();
 sky130_fd_sc_hd__decap_4 FILLER_12_20 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_39 ();
 sky130_fd_sc_hd__fill_2 FILLER_12_47 ();
 sky130_ef_sc_hd__decap_12 FILLER_12_61 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_73 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_81 ();
 sky130_fd_sc_hd__decap_8 FILLER_12_90 ();
 sky130_fd_sc_hd__decap_3 FILLER_12_98 ();
 sky130_ef_sc_hd__decap_12 FILLER_12_109 ();
 sky130_fd_sc_hd__decap_6 FILLER_12_121 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_22 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_28 ();
 sky130_fd_sc_hd__decap_3 FILLER_13_37 ();
 sky130_fd_sc_hd__decap_6 FILLER_13_50 ();
 sky130_fd_sc_hd__fill_1 FILLER_13_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_13_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_13_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_27 ();
 sky130_fd_sc_hd__decap_3 FILLER_14_29 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_52 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_62 ();
 sky130_fd_sc_hd__fill_2 FILLER_14_74 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_79 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_14_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_14_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_14_101 ();
 sky130_fd_sc_hd__decap_6 FILLER_14_118 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_15 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_27 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_31 ();
 sky130_fd_sc_hd__decap_8 FILLER_15_38 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_54 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_57 ();
 sky130_fd_sc_hd__decap_6 FILLER_15_69 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_95 ();
 sky130_fd_sc_hd__decap_4 FILLER_15_107 ();
 sky130_fd_sc_hd__fill_1 FILLER_15_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_15_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_15_125 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_3 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_25 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_53 ();
 sky130_fd_sc_hd__decap_3 FILLER_16_65 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_97 ();
 sky130_ef_sc_hd__decap_12 FILLER_16_109 ();
 sky130_fd_sc_hd__decap_6 FILLER_16_121 ();
 sky130_ef_sc_hd__decap_12 FILLER_17_6 ();
 sky130_ef_sc_hd__decap_12 FILLER_17_18 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_30 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_38 ();
 sky130_ef_sc_hd__decap_12 FILLER_17_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_17_69 ();
 sky130_fd_sc_hd__decap_6 FILLER_17_81 ();
 sky130_fd_sc_hd__fill_1 FILLER_17_87 ();
 sky130_fd_sc_hd__decap_8 FILLER_17_104 ();
 sky130_ef_sc_hd__decap_12 FILLER_17_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_17_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_53 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_65 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_77 ();
 sky130_fd_sc_hd__fill_1 FILLER_18_83 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_85 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_97 ();
 sky130_ef_sc_hd__decap_12 FILLER_18_109 ();
 sky130_fd_sc_hd__decap_6 FILLER_18_121 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_15 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_39 ();
 sky130_fd_sc_hd__decap_4 FILLER_19_51 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_55 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_69 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_81 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_93 ();
 sky130_fd_sc_hd__decap_6 FILLER_19_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_19_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_19_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_19_125 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_3 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_15 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_27 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_29 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_41 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_57 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_69 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_85 ();
 sky130_fd_sc_hd__decap_4 FILLER_20_97 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_101 ();
 sky130_fd_sc_hd__decap_6 FILLER_20_105 ();
 sky130_fd_sc_hd__fill_1 FILLER_20_111 ();
 sky130_ef_sc_hd__decap_12 FILLER_20_113 ();
 sky130_fd_sc_hd__fill_2 FILLER_20_125 ();
 assign ready_o = net20;
endmodule
