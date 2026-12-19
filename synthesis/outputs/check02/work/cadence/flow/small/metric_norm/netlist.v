module metric_norm (
	clk, 
	init, 
	update, 
	first_pairs, 
	pair_bits, 
	decisions, 
	winner);
   input clk;
   input init;
   input update;
   input [3:0] first_pairs;
   input [1:0] pair_bits;
   output [3:0] decisions;
   output [1:0] winner;

   // Internal wires
   wire winner_driver_0;
   wire winner_driver_1;
   wire FE_OFN0_n_63;
   wire FE_DBTN0_n_63;
   wire [1:0] pm_s0;
   wire [1:0] pm_s1;
   wire [1:0] bm_00;
   wire [1:0] next_s0;
   wire [1:0] next_s2;
   wire [1:0] pm_s2;
   wire [1:0] pm_s3;
   wire [1:0] bm_10;
   wire [1:0] next_s1;
   wire [1:0] next_s3;
   wire UNCONNECTED;
   wire UNCONNECTED0;
   wire UNCONNECTED1;
   wire UNCONNECTED2;
   wire UNCONNECTED3;
   wire n_0;
   wire n_1;
   wire n_2;
   wire n_3;
   wire n_4;
   wire n_5;
   wire n_6;
   wire n_7;
   wire n_8;
   wire n_9;
   wire n_10;
   wire n_11;
   wire n_12;
   wire n_13;
   wire n_14;
   wire n_15;
   wire n_16;
   wire n_17;
   wire n_18;
   wire n_19;
   wire n_20;
   wire n_21;
   wire n_22;
   wire n_23;
   wire n_24;
   wire n_25;
   wire n_26;
   wire n_27;
   wire n_28;
   wire n_29;
   wire n_30;
   wire n_31;
   wire n_32;
   wire n_33;
   wire n_34;
   wire n_35;
   wire n_36;
   wire n_37;
   wire n_38;
   wire n_39;
   wire n_40;
   wire n_41;
   wire n_42;
   wire n_43;
   wire n_44;
   wire n_45;
   wire n_46;
   wire n_47;
   wire n_48;
   wire n_49;
   wire n_50;
   wire n_51;
   wire n_52;
   wire n_53;
   wire n_54;
   wire n_55;
   wire n_56;
   wire n_57;
   wire n_58;
   wire n_59;
   wire n_60;
   wire n_61;
   wire n_62;
   wire n_63;
   wire n_64;
   wire n_65;
   wire n_66;
   wire n_67;
   wire n_68;
   wire n_69;
   wire normalize;
   wire \pair_02/n_2 ;
   wire \pair_02/n_3 ;
   wire \pair_02/n_4 ;
   wire \pair_02/n_5 ;
   wire \pair_02/n_6 ;
   wire \pair_02/n_7 ;
   wire \pair_02/n_8 ;
   wire \pair_02/n_9 ;
   wire \pair_02/n_10 ;
   wire \pair_02/n_11 ;
   wire \pair_02/n_12 ;
   wire \pair_02/n_13 ;
   wire \pair_02/n_14 ;
   wire \pair_02/n_15 ;
   wire \pair_02/n_16 ;
   wire \pair_02/n_17 ;
   wire \pair_02/n_18 ;
   wire \pair_02/n_19 ;
   wire \pair_02/n_20 ;
   wire \pair_02/n_21 ;
   wire \pair_02/n_22 ;
   wire \pair_02/n_23 ;
   wire \pair_02/n_24 ;
   wire \pair_02/n_25 ;
   wire \pair_02/n_26 ;
   wire \pair_02/n_29 ;
   wire \pair_02/n_30 ;
   wire \pair_02/n_31 ;
   wire \pair_02/n_32 ;
   wire \pair_02/n_33 ;
   wire \pair_02/n_34 ;
   wire \pair_02/n_35 ;
   wire \pair_13/n_0 ;
   wire \pair_13/n_2 ;
   wire \pair_13/n_3 ;
   wire \pair_13/n_4 ;
   wire \pair_13/n_5 ;
   wire \pair_13/n_6 ;
   wire \pair_13/n_7 ;
   wire \pair_13/n_8 ;
   wire \pair_13/n_9 ;
   wire \pair_13/n_10 ;
   wire \pair_13/n_11 ;
   wire \pair_13/n_12 ;
   wire \pair_13/n_13 ;
   wire \pair_13/n_14 ;
   wire \pair_13/n_15 ;
   wire \pair_13/n_16 ;
   wire \pair_13/n_17 ;
   wire \pair_13/n_18 ;
   wire \pair_13/n_19 ;
   wire \pair_13/n_20 ;
   wire \pair_13/n_21 ;
   wire \pair_13/n_22 ;
   wire \pair_13/n_23 ;
   wire \pair_13/n_24 ;
   wire \pair_13/n_25 ;
   wire \pair_13/n_26 ;
   wire \pair_13/n_29 ;
   wire \pair_13/n_30 ;
   wire \pair_13/n_31 ;
   wire \pair_13/n_32 ;
   wire \pair_13/n_33 ;
   wire \pair_13/n_34 ;
   wire \pair_13/n_35 ;

   // Module instantiations
   BUFX8 winner_boost_0 (
	.Y(winner[0]),
	.A(winner_driver_0));
   BUFX4 winner_boost_1 (
	.Y(winner[1]),
	.A(winner_driver_1));
   BUFX2 FE_OFC0_n_63 (
	.Y(FE_OFN0_n_63),
	.A(n_63));
   CLKINVX2 FE_DBTC0_n_63 (
	.Y(FE_DBTN0_n_63),
	.A(FE_OFN0_n_63));
   OAI22X1 \pair_02/g734__2398  (
	.Y(next_s0[1]),
	.A0(bm_00[1]),
	.A1(\pair_02/n_34 ),
	.B0(n_54),
	.B1(\pair_02/n_35 ));
   MX2X1 \pair_02/g735__5107  (
	.Y(next_s0[0]),
	.A(\pair_02/n_32 ),
	.B(\pair_02/n_33 ),
	.S0(bm_00[1]));
   OAI22X1 \pair_02/g736__6260  (
	.Y(next_s2[1]),
	.A0(bm_00[1]),
	.A1(\pair_02/n_35 ),
	.B0(n_54),
	.B1(\pair_02/n_34 ));
   MX2X1 \pair_02/g737__4319  (
	.Y(next_s2[0]),
	.A(\pair_02/n_33 ),
	.B(\pair_02/n_32 ),
	.S0(bm_00[1]));
   AOI221X1 \pair_02/g738__8428  (
	.Y(\pair_02/n_35 ),
	.A0(\pair_02/n_13 ),
	.A1(\pair_02/n_9 ),
	.B0(pm_s1[1]),
	.B1(\pair_02/n_8 ),
	.C0(\pair_02/n_31 ));
   AOI221X1 \pair_02/g739__5526  (
	.Y(\pair_02/n_34 ),
	.A0(\pair_02/n_10 ),
	.A1(\pair_02/n_9 ),
	.B0(pm_s0[1]),
	.B1(\pair_02/n_8 ),
	.C0(\pair_02/n_31 ));
   NAND3X1 \pair_02/g740__6783  (
	.Y(\pair_02/n_33 ),
	.A(\pair_02/n_19 ),
	.B(\pair_02/n_22 ),
	.C(\pair_02/n_30 ));
   NAND3X1 \pair_02/g741__3680  (
	.Y(\pair_02/n_32 ),
	.A(\pair_02/n_18 ),
	.B(\pair_02/n_20 ),
	.C(\pair_02/n_30 ));
   NOR2X1 \pair_02/g742__1617  (
	.Y(\pair_02/n_31 ),
	.A(FE_OFN0_n_63),
	.B(\pair_02/n_29 ));
   OAI221X1 \pair_02/g743__2802  (
	.Y(\pair_02/n_30 ),
	.A0(\pair_02/n_5 ),
	.A1(\pair_02/n_23 ),
	.B0(normalize),
	.B1(\pair_02/n_25 ),
	.C0(FE_DBTN0_n_63));
   AOI22X1 \pair_02/g744__1705  (
	.Y(\pair_02/n_29 ),
	.A0(\pair_02/n_5 ),
	.A1(\pair_02/n_23 ),
	.B0(normalize),
	.B1(\pair_02/n_24 ));
   OAI21X1 \pair_02/g745__5122  (
	.Y(decisions[0]),
	.A0(\pair_02/n_7 ),
	.A1(\pair_02/n_15 ),
	.B0(\pair_02/n_26 ));
   OAI21X1 \pair_02/g746__8246  (
	.Y(decisions[2]),
	.A0(\pair_02/n_6 ),
	.A1(\pair_02/n_15 ),
	.B0(\pair_02/n_26 ));
   AOI21X1 \pair_02/g747__7098  (
	.Y(\pair_02/n_26 ),
	.A0(FE_DBTN0_n_63),
	.A1(\pair_02/n_21 ),
	.B0(\pair_02/n_16 ));
   CLKINVX1 \pair_02/g748  (
	.Y(\pair_02/n_25 ),
	.A(\pair_02/n_24 ));
   MX2X1 \pair_02/g749__6131  (
	.Y(\pair_02/n_24 ),
	.A(pm_s0[1]),
	.B(pm_s1[1]),
	.S0(\pair_02/n_21 ));
   MX2X1 \pair_02/g750__1881  (
	.Y(\pair_02/n_23 ),
	.A(pm_s0[0]),
	.B(pm_s1[0]),
	.S0(\pair_02/n_21 ));
   OAI21X1 \pair_02/g751__5115  (
	.Y(\pair_02/n_22 ),
	.A0(pm_s1[0]),
	.A1(\pair_02/n_14 ),
	.B0(\pair_02/n_8 ));
   OAI21X1 \pair_02/g752__7482  (
	.Y(\pair_02/n_20 ),
	.A0(pm_s0[0]),
	.A1(\pair_02/n_16 ),
	.B0(\pair_02/n_8 ));
   OAI22X1 \pair_02/g753__4733  (
	.Y(\pair_02/n_21 ),
	.A0(pm_s1[1]),
	.A1(\pair_02/n_17 ),
	.B0(\pair_02/n_11 ),
	.B1(\pair_02/n_13 ));
   NAND2X1 \pair_02/g754__6161  (
	.Y(\pair_02/n_19 ),
	.A(pm_s1[1]),
	.B(\pair_02/n_9 ));
   NAND2X1 \pair_02/g755__9315  (
	.Y(\pair_02/n_18 ),
	.A(pm_s0[1]),
	.B(\pair_02/n_9 ));
   AOI21X1 \pair_02/g756__9945  (
	.Y(\pair_02/n_17 ),
	.A0(pm_s0[0]),
	.A1(\pair_02/n_4 ),
	.B0(pm_s0[1]));
   NOR3X1 \pair_02/g757__2883  (
	.Y(\pair_02/n_14 ),
	.A(pm_s0[1]),
	.B(pm_s0[0]),
	.C(\pair_02/n_12 ));
   NOR3X1 \pair_02/g758__2346  (
	.Y(\pair_02/n_16 ),
	.A(pm_s1[1]),
	.B(pm_s1[0]),
	.C(\pair_02/n_11 ));
   AOI211X1 \pair_02/g759__1666  (
	.Y(\pair_02/n_15 ),
	.A0(pm_s0[0]),
	.A1(pm_s1[0]),
	.B0(pm_s0[1]),
	.C0(\pair_02/n_3 ));
   CLKINVX1 \pair_02/g760  (
	.Y(\pair_02/n_12 ),
	.A(\pair_02/n_13 ));
   CLKINVX2 \pair_02/g761  (
	.Y(\pair_02/n_11 ),
	.A(\pair_02/n_10 ));
   NOR2X1 \pair_02/g762__7410  (
	.Y(\pair_02/n_13 ),
	.A(pm_s1[0]),
	.B(\pair_02/n_3 ));
   NOR2X1 \pair_02/g763__6417  (
	.Y(\pair_02/n_10 ),
	.A(pm_s0[0]),
	.B(\pair_02/n_2 ));
   NOR2X1 \pair_02/g764__5477  (
	.Y(\pair_02/n_9 ),
	.A(FE_DBTN0_n_63),
	.B(\pair_02/n_5 ));
   NAND2X1 \pair_02/g765__2398  (
	.Y(\pair_02/n_7 ),
	.A(bm_00[1]),
	.B(FE_OFN0_n_63));
   NAND2X1 \pair_02/g766__5107  (
	.Y(\pair_02/n_6 ),
	.A(n_54),
	.B(FE_OFN0_n_63));
   NOR2X1 \pair_02/g767__6260  (
	.Y(\pair_02/n_8 ),
	.A(FE_DBTN0_n_63),
	.B(normalize));
   CLKINVX2 \pair_02/g768  (
	.Y(\pair_02/n_5 ),
	.A(normalize));
   INVX2 \pair_02/g769  (
	.Y(\pair_02/n_4 ),
	.A(pm_s1[0]));
   CLKINVX1 \pair_02/g770  (
	.Y(\pair_02/n_3 ),
	.A(pm_s1[1]));
   CLKINVX1 \pair_02/g771  (
	.Y(\pair_02/n_2 ),
	.A(pm_s0[1]));
   OAI22X1 \pair_13/g734__4319  (
	.Y(next_s1[1]),
	.A0(bm_10[1]),
	.A1(\pair_13/n_34 ),
	.B0(\pair_13/n_0 ),
	.B1(\pair_13/n_35 ));
   MX2X1 \pair_13/g735__8428  (
	.Y(next_s1[0]),
	.A(\pair_13/n_32 ),
	.B(\pair_13/n_33 ),
	.S0(bm_10[1]));
   OAI22X1 \pair_13/g736__5526  (
	.Y(next_s3[1]),
	.A0(bm_10[1]),
	.A1(\pair_13/n_35 ),
	.B0(\pair_13/n_0 ),
	.B1(\pair_13/n_34 ));
   MX2X1 \pair_13/g737__6783  (
	.Y(next_s3[0]),
	.A(\pair_13/n_33 ),
	.B(\pair_13/n_32 ),
	.S0(bm_10[1]));
   AOI221X1 \pair_13/g738__3680  (
	.Y(\pair_13/n_35 ),
	.A0(\pair_13/n_13 ),
	.A1(\pair_13/n_9 ),
	.B0(pm_s3[1]),
	.B1(\pair_13/n_8 ),
	.C0(\pair_13/n_31 ));
   AOI221X1 \pair_13/g739__1617  (
	.Y(\pair_13/n_34 ),
	.A0(\pair_13/n_10 ),
	.A1(\pair_13/n_9 ),
	.B0(pm_s2[1]),
	.B1(\pair_13/n_8 ),
	.C0(\pair_13/n_31 ));
   NAND3X1 \pair_13/g740__2802  (
	.Y(\pair_13/n_33 ),
	.A(\pair_13/n_19 ),
	.B(\pair_13/n_22 ),
	.C(\pair_13/n_30 ));
   NAND3X1 \pair_13/g741__1705  (
	.Y(\pair_13/n_32 ),
	.A(\pair_13/n_18 ),
	.B(\pair_13/n_20 ),
	.C(\pair_13/n_30 ));
   NOR2X1 \pair_13/g742__5122  (
	.Y(\pair_13/n_31 ),
	.A(FE_DBTN0_n_63),
	.B(\pair_13/n_29 ));
   OAI221X1 \pair_13/g743__8246  (
	.Y(\pair_13/n_30 ),
	.A0(\pair_13/n_5 ),
	.A1(\pair_13/n_23 ),
	.B0(normalize),
	.B1(\pair_13/n_25 ),
	.C0(FE_OFN0_n_63));
   AOI22X1 \pair_13/g744__7098  (
	.Y(\pair_13/n_29 ),
	.A0(\pair_13/n_5 ),
	.A1(\pair_13/n_23 ),
	.B0(normalize),
	.B1(\pair_13/n_24 ));
   OAI21X1 \pair_13/g745__6131  (
	.Y(decisions[1]),
	.A0(\pair_13/n_7 ),
	.A1(\pair_13/n_15 ),
	.B0(\pair_13/n_26 ));
   OAI21X1 \pair_13/g746__1881  (
	.Y(decisions[3]),
	.A0(\pair_13/n_6 ),
	.A1(\pair_13/n_15 ),
	.B0(\pair_13/n_26 ));
   AOI21X1 \pair_13/g747__5115  (
	.Y(\pair_13/n_26 ),
	.A0(FE_OFN0_n_63),
	.A1(\pair_13/n_21 ),
	.B0(\pair_13/n_16 ));
   CLKINVX1 \pair_13/g748  (
	.Y(\pair_13/n_25 ),
	.A(\pair_13/n_24 ));
   MX2X1 \pair_13/g749__7482  (
	.Y(\pair_13/n_24 ),
	.A(pm_s2[1]),
	.B(pm_s3[1]),
	.S0(\pair_13/n_21 ));
   MX2X1 \pair_13/g750__4733  (
	.Y(\pair_13/n_23 ),
	.A(pm_s2[0]),
	.B(pm_s3[0]),
	.S0(\pair_13/n_21 ));
   OAI21X1 \pair_13/g751__6161  (
	.Y(\pair_13/n_22 ),
	.A0(pm_s3[0]),
	.A1(\pair_13/n_14 ),
	.B0(\pair_13/n_8 ));
   OAI21X1 \pair_13/g752__9315  (
	.Y(\pair_13/n_20 ),
	.A0(pm_s2[0]),
	.A1(\pair_13/n_16 ),
	.B0(\pair_13/n_8 ));
   OAI22X1 \pair_13/g753__9945  (
	.Y(\pair_13/n_21 ),
	.A0(pm_s3[1]),
	.A1(\pair_13/n_17 ),
	.B0(\pair_13/n_11 ),
	.B1(\pair_13/n_13 ));
   NAND2X1 \pair_13/g754__2883  (
	.Y(\pair_13/n_19 ),
	.A(pm_s3[1]),
	.B(\pair_13/n_9 ));
   NAND2X1 \pair_13/g755__2346  (
	.Y(\pair_13/n_18 ),
	.A(pm_s2[1]),
	.B(\pair_13/n_9 ));
   AOI21X1 \pair_13/g756__1666  (
	.Y(\pair_13/n_17 ),
	.A0(pm_s2[0]),
	.A1(\pair_13/n_4 ),
	.B0(pm_s2[1]));
   NOR3X1 \pair_13/g757__7410  (
	.Y(\pair_13/n_14 ),
	.A(pm_s2[1]),
	.B(pm_s2[0]),
	.C(\pair_13/n_12 ));
   NOR3X1 \pair_13/g758__6417  (
	.Y(\pair_13/n_16 ),
	.A(pm_s3[1]),
	.B(pm_s3[0]),
	.C(\pair_13/n_11 ));
   AOI211X1 \pair_13/g759__5477  (
	.Y(\pair_13/n_15 ),
	.A0(pm_s2[0]),
	.A1(pm_s3[0]),
	.B0(pm_s2[1]),
	.C0(\pair_13/n_3 ));
   CLKINVX1 \pair_13/g760  (
	.Y(\pair_13/n_12 ),
	.A(\pair_13/n_13 ));
   CLKINVX2 \pair_13/g761  (
	.Y(\pair_13/n_11 ),
	.A(\pair_13/n_10 ));
   NOR2X1 \pair_13/g762__2398  (
	.Y(\pair_13/n_13 ),
	.A(pm_s3[0]),
	.B(\pair_13/n_3 ));
   NOR2X1 \pair_13/g763__5107  (
	.Y(\pair_13/n_10 ),
	.A(pm_s2[0]),
	.B(\pair_13/n_2 ));
   NOR2X1 \pair_13/g764__6260  (
	.Y(\pair_13/n_9 ),
	.A(FE_OFN0_n_63),
	.B(\pair_13/n_5 ));
   NAND2X1 \pair_13/g765__4319  (
	.Y(\pair_13/n_7 ),
	.A(bm_10[1]),
	.B(FE_DBTN0_n_63));
   NAND2X1 \pair_13/g766__8428  (
	.Y(\pair_13/n_6 ),
	.A(\pair_13/n_0 ),
	.B(FE_DBTN0_n_63));
   NOR2X1 \pair_13/g767__5526  (
	.Y(\pair_13/n_8 ),
	.A(FE_OFN0_n_63),
	.B(normalize));
   CLKINVX2 \pair_13/g768  (
	.Y(\pair_13/n_5 ),
	.A(normalize));
   INVX2 \pair_13/g769  (
	.Y(\pair_13/n_4 ),
	.A(pm_s3[0]));
   CLKINVX1 \pair_13/g770  (
	.Y(\pair_13/n_3 ),
	.A(pm_s3[1]));
   CLKINVX1 \pair_13/g771  (
	.Y(\pair_13/n_2 ),
	.A(pm_s2[1]));
   INVX2 \pair_13/g773  (
	.Y(\pair_13/n_0 ),
	.A(bm_10[1]));
   OAI221X1 g1627__6783 (
	.Y(winner_driver_0),
	.A0(n_55),
	.A1(n_66),
	.B0(n_53),
	.B1(n_52),
	.C0(n_69));
   AOI22X1 g1628__3680 (
	.Y(n_69),
	.A0(pm_s0[1]),
	.A1(n_68),
	.B0(n_57),
	.B1(n_64));
   OAI21X1 g1629__1617 (
	.Y(winner_driver_1),
	.A0(n_46),
	.A1(n_67),
	.B0(n_66));
   CLKMX2X2 g1630__2802 (
	.Y(normalize),
	.A(n_60),
	.B(n_61),
	.S0(FE_OFN0_n_63));
   OAI22X1 g1631__1705 (
	.Y(n_68),
	.A0(pm_s1[1]),
	.A1(n_65),
	.B0(pm_s3[1]),
	.B1(n_45));
   AOI22X1 g1632__5122 (
	.Y(n_67),
	.A0(n_57),
	.A1(n_58),
	.B0(pm_s0[1]),
	.B1(n_49));
   INVX2 g1633 (
	.Y(n_65),
	.A(n_66));
   NAND2X1 g1634__8246 (
	.Y(n_66),
	.A(n_59),
	.B(n_61));
   CLKINVX1 g1635 (
	.Y(n_64),
	.A(n_62));
   AOI22X1 g1637__7098 (
	.Y(n_62),
	.A0(pm_s3[0]),
	.A1(n_56),
	.B0(pm_s1[0]),
	.B1(pm_s2[1]));
   AOI21X1 g1638__6131 (
	.Y(n_63),
	.A0(pair_bits[1]),
	.A1(n_54),
	.B0(bm_10[1]));
   NOR2X1 g1639__1881 (
	.Y(n_61),
	.A(n_53),
	.B(n_51));
   CLKINVX1 g1640 (
	.Y(n_60),
	.A(n_59));
   NOR2X1 g1641__5115 (
	.Y(n_58),
	.A(pm_s1[0]),
	.B(n_50));
   OAI22X1 g1642__7482 (
	.Y(n_59),
	.A0(pm_s3[1]),
	.A1(pm_s3[0]),
	.B0(pm_s2[0]),
	.B1(pm_s2[1]));
   NOR2X1 g1643__4733 (
	.Y(n_56),
	.A(pm_s2[0]),
	.B(n_45));
   AND2X2 g1644__6161 (
	.Y(bm_10[1]),
	.A(pair_bits[0]),
	.B(n_48));
   NOR2X1 g1645__9315 (
	.Y(n_55),
	.A(pm_s2[1]),
	.B(pm_s2[0]));
   NOR2X1 g1646__9945 (
	.Y(n_57),
	.A(pm_s0[0]),
	.B(n_47));
   CLKINVX2 g1647 (
	.Y(bm_00[1]),
	.A(n_54));
   CLKINVX1 g1648 (
	.Y(n_52),
	.A(n_51));
   NOR2X1 g1649__2883 (
	.Y(n_50),
	.A(pm_s2[0]),
	.B(pm_s3[0]));
   NAND2X1 g1650__2346 (
	.Y(n_49),
	.A(pm_s3[1]),
	.B(pm_s2[1]));
   NAND2X1 g1651__1666 (
	.Y(n_54),
	.A(pair_bits[1]),
	.B(pair_bits[0]));
   NOR2X1 g1652__7410 (
	.Y(n_53),
	.A(pm_s0[1]),
	.B(pm_s0[0]));
   NOR2X1 g1653__6417 (
	.Y(n_51),
	.A(pm_s1[1]),
	.B(pm_s1[0]));
   CLKINVX2 g1654 (
	.Y(n_48),
	.A(pair_bits[1]));
   DFFX1 \pm_s2_reg[0]  (
	.Q(pm_s2[0]),
	.QN(UNCONNECTED),
	.CK(clk),
	.D(n_41));
   DFFX1 \pm_s0_reg[0]  (
	.Q(pm_s0[0]),
	.QN(UNCONNECTED0),
	.CK(clk),
	.D(n_42));
   DFFX1 \pm_s1_reg[0]  (
	.Q(pm_s1[0]),
	.QN(UNCONNECTED1),
	.CK(clk),
	.D(n_44));
   DFFX1 \pm_s3_reg[0]  (
	.Q(pm_s3[0]),
	.QN(UNCONNECTED2),
	.CK(clk),
	.D(n_43));
   DFFX1 \pm_s2_reg[1]  (
	.Q(pm_s2[1]),
	.QN(n_45),
	.CK(clk),
	.D(n_38));
   DFFX1 \pm_s3_reg[1]  (
	.Q(pm_s3[1]),
	.QN(UNCONNECTED3),
	.CK(clk),
	.D(n_39));
   DFFX1 \pm_s1_reg[1]  (
	.Q(pm_s1[1]),
	.QN(n_46),
	.CK(clk),
	.D(n_40));
   DFFX1 \pm_s0_reg[1]  (
	.Q(pm_s0[1]),
	.QN(n_47),
	.CK(clk),
	.D(n_37));
   OAI221X1 g1719__5477 (
	.Y(n_44),
	.A0(n_18),
	.A1(n_9),
	.B0(n_19),
	.B1(n_32),
	.C0(n_35));
   OAI221X1 g1720__2398 (
	.Y(n_43),
	.A0(n_18),
	.A1(n_5),
	.B0(n_20),
	.B1(n_32),
	.C0(n_36));
   OAI221X1 g1721__5107 (
	.Y(n_42),
	.A0(n_18),
	.A1(n_7),
	.B0(n_14),
	.B1(n_32),
	.C0(n_33));
   OAI221X1 g1722__6260 (
	.Y(n_41),
	.A0(n_18),
	.A1(n_10),
	.B0(n_16),
	.B1(n_32),
	.C0(n_34));
   OAI221X1 g1723__4319 (
	.Y(n_40),
	.A0(n_18),
	.A1(n_8),
	.B0(n_19),
	.B1(n_24),
	.C0(n_27));
   OAI221X1 g1724__8428 (
	.Y(n_39),
	.A0(n_18),
	.A1(n_4),
	.B0(n_20),
	.B1(n_24),
	.C0(n_29));
   OAI221X1 g1725__5526 (
	.Y(n_38),
	.A0(n_18),
	.A1(n_3),
	.B0(n_16),
	.B1(n_25),
	.C0(n_28));
   OAI221X1 g1726__6783 (
	.Y(n_37),
	.A0(n_18),
	.A1(n_6),
	.B0(n_14),
	.B1(n_25),
	.C0(n_26));
   AOI222X1 g1727__3680 (
	.Y(n_36),
	.A0(n_20),
	.A1(n_23),
	.B0(n_17),
	.B1(n_19),
	.C0(n_12),
	.C1(pm_s3[0]));
   AOI222X1 g1728__1617 (
	.Y(n_35),
	.A0(n_19),
	.A1(n_23),
	.B0(n_17),
	.B1(n_20),
	.C0(n_12),
	.C1(pm_s1[0]));
   AOI221X1 g1729__2802 (
	.Y(n_34),
	.A0(n_14),
	.A1(n_22),
	.B0(n_12),
	.B1(pm_s2[0]),
	.C0(n_30));
   AOI221X1 g1730__1705 (
	.Y(n_33),
	.A0(n_16),
	.A1(n_22),
	.B0(n_12),
	.B1(pm_s0[0]),
	.C0(n_31));
   NOR2X1 g1731__5122 (
	.Y(n_31),
	.A(n_13),
	.B(n_25));
   NOR2X1 g1732__8246 (
	.Y(n_30),
	.A(n_15),
	.B(n_25));
   OAI211X1 g1733__7098 (
	.Y(n_32),
	.A0(first_pairs[3]),
	.A1(first_pairs[2]),
	.B0(init),
	.C0(n_11));
   AOI22X1 g1734__6131 (
	.Y(n_29),
	.A0(n_12),
	.A1(pm_s3[1]),
	.B0(init),
	.B1(n_19));
   AOI22X1 g1735__1881 (
	.Y(n_28),
	.A0(init),
	.A1(n_14),
	.B0(n_12),
	.B1(pm_s2[1]));
   AOI22X1 g1736__5115 (
	.Y(n_27),
	.A0(n_12),
	.A1(pm_s1[1]),
	.B0(init),
	.B1(n_20));
   AOI22X1 g1737__7482 (
	.Y(n_26),
	.A0(n_12),
	.A1(pm_s0[1]),
	.B0(init),
	.B1(n_16));
   NAND2X1 g1738__4733 (
	.Y(n_25),
	.A(first_pairs[2]),
	.B(n_17));
   CLKINVX1 g1739 (
	.Y(n_24),
	.A(n_23));
   NOR2X1 g1740__6161 (
	.Y(n_23),
	.A(first_pairs[2]),
	.B(n_21));
   INVX2 g1741 (
	.Y(n_21),
	.A(n_22));
   NOR2X1 g1742__9315 (
	.Y(n_22),
	.A(first_pairs[3]),
	.B(n_0));
   NOR2X1 g1743__9945 (
	.Y(n_20),
	.A(first_pairs[1]),
	.B(n_1));
   NOR2X1 g1744__2883 (
	.Y(n_19),
	.A(first_pairs[0]),
	.B(n_2));
   NAND2X1 g1745__2346 (
	.Y(n_18),
	.A(update),
	.B(n_0));
   CLKINVX2 g1746 (
	.Y(n_16),
	.A(n_15));
   INVX2 g1747 (
	.Y(n_13),
	.A(n_14));
   NAND2X1 g1748__1666 (
	.Y(n_11),
	.A(first_pairs[3]),
	.B(first_pairs[2]));
   AND2X1 g1749__7410 (
	.Y(n_17),
	.A(init),
	.B(first_pairs[3]));
   NAND2X1 g1750__6417 (
	.Y(n_15),
	.A(first_pairs[1]),
	.B(first_pairs[0]));
   NOR2X1 g1751__5477 (
	.Y(n_14),
	.A(first_pairs[1]),
	.B(first_pairs[0]));
   NOR2X2 g1752__2398 (
	.Y(n_12),
	.A(init),
	.B(update));
   CLKINVX1 g1753 (
	.Y(n_10),
	.A(next_s2[0]));
   CLKINVX1 g1754 (
	.Y(n_9),
	.A(next_s1[0]));
   CLKINVX1 g1755 (
	.Y(n_8),
	.A(next_s1[1]));
   CLKINVX1 g1756 (
	.Y(n_7),
	.A(next_s0[0]));
   CLKINVX1 g1757 (
	.Y(n_6),
	.A(next_s0[1]));
   CLKINVX1 g1758 (
	.Y(n_5),
	.A(next_s3[0]));
   CLKINVX1 g1759 (
	.Y(n_4),
	.A(next_s3[1]));
   CLKINVX1 g1760 (
	.Y(n_3),
	.A(next_s2[1]));
   CLKINVX1 g1761 (
	.Y(n_2),
	.A(first_pairs[1]));
   INVX2 g1762 (
	.Y(n_1),
	.A(first_pairs[0]));
   CLKINVX2 g1763 (
	.Y(n_0),
	.A(init));
endmodule
